--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE number_guess;
--
-- Name: number_guess; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE number_guess WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE number_guess OWNER TO freecodecamp;

\connect number_guess

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: users; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.users (
    user_id integer NOT NULL,
    username character varying(22) NOT NULL,
    games_played integer DEFAULT 0 NOT NULL,
    best_game integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.users OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.users_user_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.users_user_id_seq OWNER TO freecodecamp;

--
-- Name: users_user_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.users_user_id_seq OWNED BY public.users.user_id;


--
-- Name: users user_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users ALTER COLUMN user_id SET DEFAULT nextval('public.users_user_id_seq'::regclass);


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.users VALUES (2, 'user_1773917540858', 2, 10);
INSERT INTO public.users VALUES (1, 'user_1773917540859', 5, 142);
INSERT INTO public.users VALUES (52, 'user_1773918365900', 2, 223);
INSERT INTO public.users VALUES (4, 'user_1773917572929', 2, 20);
INSERT INTO public.users VALUES (51, 'user_1773918365901', 5, 82);
INSERT INTO public.users VALUES (3, 'user_1773917572930', 5, 4);
INSERT INTO public.users VALUES (6, 'user_1773917614887', 2, 869);
INSERT INTO public.users VALUES (54, 'user_1773918449821', 2, 495);
INSERT INTO public.users VALUES (5, 'user_1773917614888', 5, 108);
INSERT INTO public.users VALUES (53, 'user_1773918449822', 5, 183);
INSERT INTO public.users VALUES (8, 'user_1773917716534', 2, 486);
INSERT INTO public.users VALUES (7, 'user_1773917716535', 5, 177);
INSERT INTO public.users VALUES (10, 'user_1773917719142', 2, 228);
INSERT INTO public.users VALUES (56, 'user_1773918468910', 2, 261);
INSERT INTO public.users VALUES (9, 'user_1773917719143', 5, 132);
INSERT INTO public.users VALUES (11, 'test', 1, 15);
INSERT INTO public.users VALUES (55, 'user_1773918468911', 5, 122);
INSERT INTO public.users VALUES (13, 'user_1773917838492', 2, 78);
INSERT INTO public.users VALUES (12, 'user_1773917838493', 5, 110);
INSERT INTO public.users VALUES (58, 'user_1773918542222', 2, 625);
INSERT INTO public.users VALUES (15, 'user_1773917855727', 2, 222);
INSERT INTO public.users VALUES (14, 'user_1773917855728', 5, 80);
INSERT INTO public.users VALUES (57, 'user_1773918542223', 5, 163);
INSERT INTO public.users VALUES (17, 'user_1773917888927', 2, 278);
INSERT INTO public.users VALUES (16, 'user_1773917888928', 5, 187);
INSERT INTO public.users VALUES (60, 'user_1773918562212', 2, 65);
INSERT INTO public.users VALUES (19, 'user_1773917935865', 2, 74);
INSERT INTO public.users VALUES (59, 'user_1773918562213', 5, 271);
INSERT INTO public.users VALUES (18, 'user_1773917935866', 5, 158);
INSERT INTO public.users VALUES (21, 'user_1773917938440', 2, 790);
INSERT INTO public.users VALUES (20, 'user_1773917938441', 5, 96);
INSERT INTO public.users VALUES (62, 'user_1773918571354', 2, 153);
INSERT INTO public.users VALUES (61, 'user_1773918571355', 5, 66);
INSERT INTO public.users VALUES (64, 'user_1773918676227', 2, 117);
INSERT INTO public.users VALUES (63, 'user_1773918676228', 5, 90);
INSERT INTO public.users VALUES (66, 'user_1773918693675', 2, 115);
INSERT INTO public.users VALUES (65, 'user_1773918693676', 5, 2);
INSERT INTO public.users VALUES (68, 'user_1773918797041', 2, 596);
INSERT INTO public.users VALUES (67, 'user_1773918797042', 5, 141);
INSERT INTO public.users VALUES (70, 'user_1773918809448', 2, 329);
INSERT INTO public.users VALUES (69, 'user_1773918809449', 5, 84);


--
-- Name: users_user_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.users_user_id_seq', 70, true);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (user_id);


--
-- Name: users users_username_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_username_key UNIQUE (username);


--
-- PostgreSQL database dump complete
--

