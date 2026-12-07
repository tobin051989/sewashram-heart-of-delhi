DROP POLICY IF EXISTS "Anyone can subscribe" ON public.contacts;
CREATE POLICY "Anyone can subscribe" ON public.contacts
FOR INSERT TO anon, authenticated
WITH CHECK (
  subscribed = true
  AND char_length(email) BETWEEN 3 AND 255
  AND email ~* '^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$'
  AND (name IS NULL OR char_length(name) <= 100)
);