-- CREATE DATABASE pizza_sales;
-- USE pizza_sales;


-- Retrieve the total number of orders placed.

-- SELECT COUNT(*) AS total_orders
-- FROM orders


-- Calculate the total revenue generated from pizza sales.

-- SELECT sum(od.quantity * p.price) as total_revenue
-- from order_details od
-- join pizzas p 
-- on od.pizza_id = p.pizza_id;


-- Identify the highest-priced pizza.

-- SELECT pt.name , p.price
-- FROM pizza_types pt
-- JOIN pizzas p
-- ON p.pizza_type_id = pt.pizza_type_id
-- order by p.price desc
-- limit 1;


-- Identify the most common pizza size ordered.

-- SELECT p.size, COUNT(od.quantity) AS order_count
-- FROM pizzas p
-- JOIN order_details od ON p.pizza_id = od.pizza_id
-- GROUP BY p.size
-- ORDER BY order_count DESC
-- LIMIT 1;



-- List the top 5 most ordered pizza types along with their quantities.

-- SELECT pt.name , SuM(od.quantity) as total_quant
-- FROM pizza_types pt
-- JOIN pizzas p
-- ON p.pizza_type_id = pt.pizza_type_id
-- JOIN order_details od
-- ON p.pizza_id = od.pizza_id
-- group by pt.name
-- ORDER BY total_quant desc
-- LIMIT 5;



-- Join the necessary tables to find the total quantity of each pizza category ordered.

-- SELECT pt.category , SUM(od.quantity) as category_count
-- FROM pizza_types pt
-- JOIN pizzas p
-- ON p.pizza_type_id = pt.pizza_type_id
-- JOIN order_details od 
-- ON od.pizza_id = p.pizza_id
-- group by pt.category
-- order by category_count desc;




-- Determine the distribution of orders by hour of the day.

-- SELECT hour(order_time)as hour , count(order_id) as count
-- FROM orders 
-- GROUP BY hour(order_time);



-- Join relevant tables to find the category-wise distribution of pizzas.

-- SELECT category, count(name) 
-- FROM pizza_types
-- GROUP BY category;

 
 
 -- Group the orders by date and calculate the average number of pizzas ordered per day.

-- SELECT AVG(quant) from
-- (SELECT o.order_date as dates , sum(od.quantity) quant
-- FROM orders o 
-- JOIN order_details od
-- ON o.order_id = od.order_id
-- GROUP BY dates)as order_quant;




-- Determine the top 3 most ordered pizza types based on revenue.

-- SELECT pt.name as pizza_name,  SUM(od.quantity * p.price) as revenue
-- FROM pizzas p 
-- JOIN order_details od
-- ON od.pizza_id = p.pizza_id
-- JOIN pizza_types pt
-- ON pt.pizza_type_id = p.pizza_type_id
-- GROUP BY pizza_name
-- ORDER BY revenue desc
-- limit 3;




-- Calculate the percentage contribution of each pizza type to total revenue.

-- SELECT pt.category AS category,
-- (SUM(od.quantity * p.price) / (SELECT SUM(od.quantity * p.price)
-- FROM order_details od
-- JOIN pizzas p ON od.pizza_id = p.pizza_id)) * 100 AS revenue
-- FROM pizzas p
-- JOIN order_details od ON od.pizza_id = p.pizza_id
-- JOIN pizza_types pt ON pt.pizza_type_id = p.pizza_type_id
-- GROUP BY category
-- ORDER BY revenue DESC;



-- Analyze the cumulative revenue generated over time.

-- SELECT order_date , sum(revenue) over (order by order_date) as cum_revenue
-- FROM
-- (SELECT o.order_date , SUM(od.quantity * p.price) as revenue
-- FROM order_details od
-- join orders o 
-- ON od.order_id = o.order_id
-- JOIN pizzas p 
-- ON p.pizza_id = od.pizza_id
-- GROUP BY o.order_date) as sales




-- Determine the top 3 most ordered pizza types based on revenue for each pizza category.

-- SELECT name,  revenue
-- from
-- (select category , name , revenue , 
-- rank() over (partition by category order by revenue desc) as rn
-- FROM
-- (SELECT pt.name , pt.category , SUM(od.quantity * p.price) as revenue
-- FROM pizza_types pt
-- JOIN pizzas p 
-- ON p.pizza_type_id = pt.pizza_type_id
-- JOIN order_details od
-- on p.pizza_id = od.pizza_id
-- GROUP BY pt.category, pt.name) as a) as b
-- where rn<= 3;