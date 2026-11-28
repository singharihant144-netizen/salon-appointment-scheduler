--
-- PostgreSQL database dump
--

DROP DATABASE IF EXISTS salon;
CREATE DATABASE salon WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';

ALTER DATABASE salon OWNER TO freecodecamp;

\connect salon

CREATE TABLE public.services (
    service_id SERIAL PRIMARY KEY,
    name VARCHAR(60) NOT NULL
);

ALTER TABLE public.services OWNER TO freecodecamp;

CREATE TABLE public.customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(60) NOT NULL,
    phone VARCHAR(60) UNIQUE NOT NULL
);

ALTER TABLE public.customers OWNER TO freecodecamp;

CREATE TABLE public.appointments (
    appointment_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES public.customers(customer_id),
    service_id INT NOT NULL REFERENCES public.services(service_id),
    time VARCHAR(60) NOT NULL
);

ALTER TABLE public.appointments OWNER TO freecodecamp;

INSERT INTO public.services (service_id, name) VALUES (1, 'cut'), (2, 'color'), (3, 'perm'), (4, 'style'), (5, 'trim');

SELECT pg_catalog.setval('public.services_service_id_seq', 5, true);
SELECT pg_catalog.setval('public.customers_customer_id_seq', 11, true);
SELECT pg_catalog.setval('public.appointments_appointment_id_seq', 15, true);

--
-- PostgreSQL database dump complete
--
