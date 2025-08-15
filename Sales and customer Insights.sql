CREATE DATABASE sales_analysis;
USE sales_analysis;

-- Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    email VARCHAR(100),
    region VARCHAR(50),
    signup_date DATE
);

-- Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- Order Items Table
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (name, email, region, signup_date) VALUES
('Alice Johnson', 'alice@example.com', 'North', '2023-01-10'),
('Bob Smith', 'bob@example.com', 'South', '2023-03-15'),
('Charlie Brown', 'charlie@example.com', 'East', '2023-02-20');

INSERT INTO products (name, category, price) VALUES
('Laptop', 'Electronics', 800),
('Headphones', 'Electronics', 50),
('Coffee Maker', 'Home Appliances', 120);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2023-04-01'),
(2, '2023-04-05'),
(1, '2023-05-10');

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(1, 1, 1),  -- Alice buys Laptop
(1, 2, 2),  -- Alice buys 2 Headphones
(2, 3, 1),  -- Bob buys Coffee Maker
(3, 2, 1);  -- Alice buys 1 Headphone

-- Monthly Revenue
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
       SUM(oi.quantity * p.price) AS total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY month
ORDER BY month;

-- Top Customers by Revenue
SELECT c.name,
       SUM(oi.quantity * p.price) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 5;

-- Best Selling Products
SELECT p.name,
       SUM(oi.quantity) AS total_sold
FROM products p
JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id
ORDER BY total_sold DESC;

