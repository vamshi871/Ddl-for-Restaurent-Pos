-- Create Database
CREATE DATABASE RestaurantPOS;
USE RestaurantPOS;

-- Tables Table
CREATE TABLE Tables (
    table_id INT PRIMARY KEY,
    table_number INT,
    capacity INT,
    status VARCHAR(20)
);

-- Menu Table
CREATE TABLE Menu (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Bills Table
CREATE TABLE Bills (
    bill_id INT PRIMARY KEY,
    table_id INT,
    bill_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (table_id) REFERENCES Tables(table_id)
);

-- Order_Items Table
CREATE TABLE Order_Items (
    order_id INT PRIMARY KEY,
    bill_id INT,
    item_id INT,
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (bill_id) REFERENCES Bills(bill_id),
    FOREIGN KEY (item_id) REFERENCES Menu(item_id)
);

-- Insert Sample Data
INSERT INTO Tables VALUES
(101, 1, 4, 'Available'),
(102, 2, 6, 'Occupied');

INSERT INTO Menu VALUES
(201, 'Biryani', 'Main Course', 250),
(202, 'Pizza', 'Fast Food', 300);

INSERT INTO Bills VALUES
(301, 101, '2025-02-10', 800),
(302, 102, '2025-02-10', 1200);

INSERT INTO Order_Items VALUES
(401, 301, 201, 2, 500),
(402, 302, 202, 3, 900);

-- Aggregate Queries

-- Total Sales
SELECT SUM(total_amount) AS total_sales FROM Bills;

-- Daily Sales
SELECT bill_date, SUM(total_amount) AS daily_sales
FROM Bills
GROUP BY bill_date;

-- Item-wise Sales
SELECT m.item_name, SUM(o.quantity) AS total_sold
FROM Order_Items o
JOIN Menu m ON o.item_id = m.item_id
GROUP BY m.item_name;
