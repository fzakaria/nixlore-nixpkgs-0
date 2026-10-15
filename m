From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nezha-theme-admin: 2.3.4 -> 2.3.8
Date: Thu, 15 Oct 2026 18:54:01 +0000
Message-ID: <574556.patch.a91a7c9f53d3@nixpkgs.nixlore.dev>
In-Reply-To: <574556@nixpkgs.nixlore.dev>
References: <574556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574556/commits/a91a7c9f53d3da04cff59b55b0c20685fe906a68
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e70d5dae718f5919d61609859952c6f339797021)
---
 .../ne/nezha-theme-admin/package-lock.json    | 1849 ++++++++---------
 pkgs/by-name/ne/nezha-theme-admin/package.nix |    6 +-
 2 files changed, 891 insertions(+), 964 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-theme-admin/package-lock.json b/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
index 14b4103d8da4..8ecbb8cb4347 100644
--- a/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
+++ b/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
@@ -8,7 +8,7 @@
             "name": "admin-frontend",
             "version": "0.0.0",
             "dependencies": {
-                "@hookform/resolvers": "^5.7.1",
+                "@hookform/resolvers": "^5.9.1",
                 "@radix-ui/react-alert-dialog": "^1.1.23",
                 "@radix-ui/react-avatar": "^1.2.6",
                 "@radix-ui/react-checkbox": "^1.3.11",
@@ -24,9 +24,9 @@
                 "@radix-ui/react-switch": "^1.3.7",
                 "@radix-ui/react-tabs": "^1.1.21",
                 "@tailwindcss/postcss": "^4.3.3",
-                "@tanstack/react-table": "^9.1.2",
+                "@tanstack/react-table": "^9.2.4",
                 "@trivago/prettier-plugin-sort-imports": "^6.0.2",
-                "@types/luxon": "^3.7.4",
+                "@types/luxon": "^3.7.6",
                 "@xterm/addon-fit": "^0.11.0",
                 "@xterm/xterm": "^6.0.0",
                 "class-variance-authority": "^0.7.1",
@@ -34,53 +34,53 @@
                 "cmdk": "^1.1.1",
                 "copy-to-clipboard": "^4.0.2",
                 "date-fns": "^4.4.0",
-                "framer-motion": "^13.1.0",
-                "i18next": "^26.3.6",
+                "framer-motion": "^13.4.6",
+                "i18next": "^26.4.2",
                 "i18next-browser-languagedetector": "^8.2.1",
                 "jotai-zustand": "^0.6.0",
-                "lucide-react": "^1.31.0",
+                "lucide-react": "^1.49.0",
                 "luxon": "^3.7.2",
                 "next-themes": "^0.4.6",
                 "prettier-plugin-tailwindcss": "^0.8.1",
-                "react": "^19.2.8",
+                "react": "^19.3.0",
                 "react-day-picker": "^10.0.1",
-                "react-dom": "^19.2.8",
-                "react-hook-form": "^7.85.0",
-                "react-i18next": "^17.0.11",
-                "react-router-dom": "^7.18.2",
-                "react-virtuoso": "^4.18.11",
-                "simple-icons": "^16.28.0",
+                "react-dom": "^19.3.0",
+                "react-hook-form": "^7.89.0",
+                "react-i18next": "^17.0.15",
+                "react-router-dom": "^7.18.4",
+                "react-virtuoso": "^4.18.16",
+                "simple-icons": "^16.33.0",
                 "sonner": "^2.0.8",
-                "swr": "^2.5.0",
-                "tailwind-merge": "^3.6.0",
+                "swr": "^2.5.1",
+                "tailwind-merge": "^3.7.0",
                 "tailwindcss-animate": "^1.0.7",
                 "vaul": "^1.1.2",
-                "zod": "^4.4.3",
-                "zustand": "^5.0.14"
+                "zod": "^4.6.5",
+                "zustand": "^5.0.15"
             },
             "devDependencies": {
-                "@playwright/test": "^1.62.1",
-                "@testing-library/dom": "^10.4.1",
-                "@testing-library/react": "^16.3.2",
-                "@types/node": "^26.2.0",
-                "@types/react": "^19.2.18",
-                "@types/react-dom": "^19.2.4",
-                "@vitejs/plugin-react": "^6.0.5",
-                "autoprefixer": "^10.5.4",
-                "jsdom": "^30.0.1",
-                "oxlint": "1.78.0",
-                "postcss": "8.5.26",
-                "swagger-typescript-api": "^13.12.6",
+                "@playwright/test": "^1.63.0",
+                "@testing-library/dom": "^10.4.2",
+                "@testing-library/react": "^16.3.3",
+                "@types/node": "^26.6.3",
+                "@types/react": "^19.3.0",
+                "@types/react-dom": "^19.3.0",
+                "@vitejs/plugin-react": "^6.1.1",
+                "autoprefixer": "^10.6.1",
+                "jsdom": "^30.1.1",
+                "oxlint": "1.86.0",
+                "postcss": "8.5.28",
+                "swagger-typescript-api": "^13.13.0",
                 "tailwindcss": "4.3.3",
                 "typescript": "~7.0.2",
-                "vite": "^8.2.1",
-                "vitest": "^4.1.10"
+                "vite": "^8.3.1",
+                "vitest": "^5.0.2"
             }
         },
         "node_modules/@alloc/quick-lru": {
-            "version": "5.2.0",
-            "resolved": "https://registry.npmjs.org/@alloc/quick-lru/-/quick-lru-5.2.0.tgz",
-            "integrity": "sha512-UrcABB+4bUrFABwbluTIBErXwvbsU/V7TZWfmbgJfbkwiBuziS9gxdODUyuiecfdGQ85jglMW6juS3+z5TsKLw==",
+            "version": "5.3.0",
+            "resolved": "https://registry.npmjs.org/@alloc/quick-lru/-/quick-lru-5.3.0.tgz",
+            "integrity": "sha512-U4+70Pc5ZS9osnCBCE5Jha/ciHM+Yp+CNMNC/7HvYbNRk1Ldd+f7qO65W5qfhu/TCv+/ozljlXXe9Nj8419DMA==",
             "license": "MIT",
             "engines": {
                 "node": ">=10"
@@ -142,36 +142,36 @@
             }
         },
         "node_modules/@asamuzakjp/css-color": {
-            "version": "6.0.7",
-            "resolved": "https://registry.npmjs.org/@asamuzakjp/css-color/-/css-color-6.0.7.tgz",
-            "integrity": "sha512-vC/bk1Lz7Tn/EfU9/apOTBk80/8dyGyWMowPoV1tJ52muDGsDqt2HPT2klrFUiY60MQmQv9q8yIht15JnBgDGw==",
+            "version": "7.1.5",
+            "resolved": "https://registry.npmjs.org/@asamuzakjp/css-color/-/css-color-7.1.5.tgz",
+            "integrity": "sha512-jCpAvj8apa7SKHZYogk0rbXB3Kb0hLFrpkWF+Ap+vBA5rirItnpv9NKyAyEuDuFizvl0qwnj6JWR70RGJ0rOlw==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@csstools/css-calc": "^3.3.0",
-                "@csstools/css-color-parser": "^4.1.10",
-                "@csstools/css-parser-algorithms": "^4.0.0",
-                "@csstools/css-tokenizer": "^4.0.0",
-                "lru-cache": "^11.5.2"
+                "@csstools/css-calc": "^3.4.3",
+                "@csstools/css-color-parser": "^4.2.6",
+                "@csstools/css-parser-algorithms": "^4.0.2",
+                "@csstools/css-tokenizer": "^4.0.2",
+                "lru-cache": "^11.5.3"
             },
             "engines": {
-                "node": "^22.13.0 || >=24.0.0"
+                "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
             }
         },
         "node_modules/@asamuzakjp/dom-selector": {
-            "version": "8.3.2",
-            "resolved": "https://registry.npmjs.org/@asamuzakjp/dom-selector/-/dom-selector-8.3.2.tgz",
-            "integrity": "sha512-93Z1N+BQNXysodoicpOIyNh2drHfz/CTf9nnT0FEx72GJcIiwgydD7tGAr78j41LsYn3hlRn+LdGPuBLn1Bl8Q==",
+            "version": "9.2.4",
+            "resolved": "https://registry.npmjs.org/@asamuzakjp/dom-selector/-/dom-selector-9.2.4.tgz",
+            "integrity": "sha512-YnVzxDxLaqL0t7Q4wfcgHZjg55Wm6y5EaO7Bhu3q9J7wq/8iw3PhsnWiOQhYekx4VexnbkgWpTT6n+QIV7kczw==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "bidi-js": "^1.0.3",
+                "bidi-js": "^1.1.0",
                 "css-tree": "^3.2.1",
                 "is-potential-custom-element-name": "^1.0.1",
-                "lru-cache": "^11.5.2"
+                "lru-cache": "^11.5.3"
             },
             "engines": {
-                "node": "^22.13.0 || >=24.0.0"
+                "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
             }
         },
         "node_modules/@babel/code-frame": {
@@ -232,9 +232,9 @@
             }
         },
         "node_modules/@babel/parser": {
-            "version": "7.29.8",
-            "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.8.tgz",
-            "integrity": "sha512-E8lTAYNB1KW+FH+VGJuZM1ioAx2E6oVlvQFRrf5P8ZZmsiJXYAD9vTFV7yyEURNzgh1dFqMZuO6tUwcARbqFCA==",
+            "version": "7.29.9",
+            "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.9.tgz",
+            "integrity": "sha512-CjXrNHTnvqBVqHgdBysY3vk2T8tpJHb5/RMeHJBTyVa9xgugCB0CJTx/3oO8RV2QRQP391RWpB7D6hLjm8V9uA==",
             "license": "MIT",
             "dependencies": {
                 "@babel/types": "^7.29.8"
@@ -247,9 +247,9 @@
             }
         },
         "node_modules/@babel/runtime": {
-            "version": "7.29.7",
-            "resolved": "https://registry.npmjs.org/@babel/runtime/-/runtime-7.29.7.tgz",
-            "integrity": "sha512-Nq8OhGWiZIZGV6hLHoyAKLLcJihP/xFeBMGJoUrxTX2psI8dCifzLhZISFb+VWS3wFMRDmCGw5R+dOySCqPLhw==",
+            "version": "7.29.10",
+            "resolved": "https://registry.npmjs.org/@babel/runtime/-/runtime-7.29.10.tgz",
+            "integrity": "sha512-NpugTzbKgGrNe45Ui32cN8vCFFMxVtP/9rtfwv0nP5FRDAjvYBxJcLVpYA9mr1jxP6cnIT7x9LUzuDTbWYYNRA==",
             "license": "MIT",
             "engines": {
                 "node": ">=6.9.0"
@@ -270,15 +270,15 @@
             }
         },
         "node_modules/@babel/traverse": {
-            "version": "7.29.8",
-            "resolved": "https://registry.npmjs.org/@babel/traverse/-/traverse-7.29.8.tgz",
-            "integrity": "sha512-I5z7H3bf/41ktsNVLtpN0wAa336HkqIHQ5BuPLEhTkt1jVSyZpeNKIzTgEWmlxjdg81R0IgUCcaE+Ok3NvrfZg==",
+            "version": "7.29.10",
+            "resolved": "https://registry.npmjs.org/@babel/traverse/-/traverse-7.29.10.tgz",
+            "integrity": "sha512-B3lYAs2nkKskbgQ1nfy8Ma9ao9Q1rntTAQHrzzyDuj+TSO+X3le6PfWwqDvodsb+OumE10eMFfuMCTQSQ5iuIQ==",
             "license": "MIT",
             "dependencies": {
                 "@babel/code-frame": "^7.29.7",
                 "@babel/generator": "^7.29.8",
                 "@babel/helper-globals": "^7.29.7",
-                "@babel/parser": "^7.29.8",
+                "@babel/parser": "^7.29.9",
                 "@babel/template": "^7.29.7",
                 "@babel/types": "^7.29.8",
                 "debug": "^4.3.1"
@@ -331,22 +331,22 @@
             "license": "MIT OR Apache-2.0"
         },
         "node_modules/@bramus/specificity": {
-            "version": "2.4.2",
-            "resolved": "https://registry.npmjs.org/@bramus/specificity/-/specificity-2.4.2.tgz",
-            "integrity": "sha512-ctxtJ/eA+t+6q2++vj5j7FYX3nRu311q1wfYH3xjlLOsczhlhxAg2FWNUXhpGvAw3BWo1xBcvOV6/YLc2r5FJw==",
+            "version": "2.4.3",
+            "resolved": "https://registry.npmjs.org/@bramus/specificity/-/specificity-2.4.3.tgz",
+            "integrity": "sha512-0GEz8qJWokkUVYQYRukmkSHIFNoBH8QTreeHrAFbvz1XFYc3Y+puhMs8PQ5x8GNugiC2l5jvDBXKLbBIByeSBw==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "css-tree": "^3.0.0"
+                "css-tree": "^3.2.1"
             },
             "bin": {
                 "specificity": "bin/cli.js"
             }
         },
         "node_modules/@csstools/color-helpers": {
-            "version": "6.1.0",
-            "resolved": "https://registry.npmjs.org/@csstools/color-helpers/-/color-helpers-6.1.0.tgz",
-            "integrity": "sha512-064IFJdjTfUqnjpCVpMOdbr8FLQBhinbZj6yRv2An2E41O/pLEXqfFRWqGq/SxlE5PEUYTlvWsG2r8MswAVvkg==",
+            "version": "6.1.2",
+            "resolved": "https://registry.npmjs.org/@csstools/color-helpers/-/color-helpers-6.1.2.tgz",
+            "integrity": "sha512-grhRy3OKmniaAEKXMjua5z/EODX0MSqBGjunw8+j/3HQjOnahs2AGhvEOIYVUWcU6ScApbhLhVrQTX8XqrMrow==",
             "dev": true,
             "funding": [
                 {
@@ -364,9 +364,9 @@
             }
         },
         "node_modules/@csstools/css-calc": {
-            "version": "3.3.0",
-            "resolved": "https://registry.npmjs.org/@csstools/css-calc/-/css-calc-3.3.0.tgz",
-            "integrity": "sha512-c5ihYsPkdG6JCkU2zTMm4+k6r7RXuGxtWYhu5DHMIiF1FHzrfmHL5so11AoFpUv/tu61xfcmT4AmKoFfMPoqdQ==",
+            "version": "3.4.3",
+            "resolved": "https://registry.npmjs.org/@csstools/css-calc/-/css-calc-3.4.3.tgz",
+            "integrity": "sha512-iex20d8CHVkyvg6B7UKV7uHnI2Bqo9g+EFfT9E0y+GvTvhZ/DwONJ+9aKb1dlqm0ZiGsL5RXjp0fCoJYnkeDjA==",
             "dev": true,
             "funding": [
                 {
@@ -383,14 +383,14 @@
                 "node": ">=20.19.0"
             },
             "peerDependencies": {
-                "@csstools/css-parser-algorithms": "^4.0.0",
-                "@csstools/css-tokenizer": "^4.0.0"
+                "@csstools/css-parser-algorithms": "^4.0.2",
+                "@csstools/css-tokenizer": "^4.0.2"
             }
         },
         "node_modules/@csstools/css-color-parser": {
-            "version": "4.1.10",
-            "resolved": "https://registry.npmjs.org/@csstools/css-color-parser/-/css-color-parser-4.1.10.tgz",
-            "integrity": "sha512-UZhQLIUyJaaMepqehrCODwCg2KW25vFvLWBmqYFaPclYvvxzj/sG8LBOhBFCp11i9uE7t1EyS+RAoV9tztPFyw==",
+            "version": "4.2.6",
+            "resolved": "https://registry.npmjs.org/@csstools/css-color-parser/-/css-color-parser-4.2.6.tgz",
+            "integrity": "sha512-iiPQ3iRWwnJkeEn6RIu6SJPr7hYrLz6XZ9s/QZl+2/LI5KQVjpl2fdmDSZKuD4xP6GMmMPgHFFXg6k1Wkz0Trg==",
             "dev": true,
             "funding": [
                 {
@@ -404,21 +404,21 @@
             ],
             "license": "MIT",
             "dependencies": {
-                "@csstools/color-helpers": "^6.1.0",
-                "@csstools/css-calc": "^3.3.0"
+                "@csstools/color-helpers": "^6.1.2",
+                "@csstools/css-calc": "^3.4.3"
             },
             "engines": {
                 "node": ">=20.19.0"
             },
             "peerDependencies": {
-                "@csstools/css-parser-algorithms": "^4.0.0",
-                "@csstools/css-tokenizer": "^4.0.0"
+                "@csstools/css-parser-algorithms": "^4.0.2",
+                "@csstools/css-tokenizer": "^4.0.2"
             }
         },
         "node_modules/@csstools/css-parser-algorithms": {
-            "version": "4.0.0",
-            "resolved": "https://registry.npmjs.org/@csstools/css-parser-algorithms/-/css-parser-algorithms-4.0.0.tgz",
-            "integrity": "sha512-+B87qS7fIG3L5h3qwJ/IFbjoVoOe/bpOdh9hAjXbvx0o8ImEmUsGXN0inFOnk2ChCFgqkkGFQ+TpM5rbhkKe4w==",
+            "version": "4.0.2",
+            "resolved": "https://registry.npmjs.org/@csstools/css-parser-algorithms/-/css-parser-algorithms-4.0.2.tgz",
+            "integrity": "sha512-40cSKyMvK+tq4qz6Awrlye2WGuOKt3FwPgtGg6KTfbHOWNw+Rk1rzbAtZnZ6IBhsY491HLRnDXwoyBAijmmILA==",
             "dev": true,
             "funding": [
                 {
@@ -435,13 +435,13 @@
                 "node": ">=20.19.0"
             },
             "peerDependencies": {
-                "@csstools/css-tokenizer": "^4.0.0"
+                "@csstools/css-tokenizer": "^4.0.2"
             }
         },
         "node_modules/@csstools/css-syntax-patches-for-csstree": {
-            "version": "1.1.7",
-            "resolved": "https://registry.npmjs.org/@csstools/css-syntax-patches-for-csstree/-/css-syntax-patches-for-csstree-1.1.7.tgz",
-            "integrity": "sha512-fQ+05118eQS1cofO3aJpB5efgpBZMvIzwr/sbC8kDLVA5XLG8q1kJV5yzrUAI1f7lvhPnm8fgIjzFB8/O/5Dig==",
+            "version": "1.1.15",
+            "resolved": "https://registry.npmjs.org/@csstools/css-syntax-patches-for-csstree/-/css-syntax-patches-for-csstree-1.1.15.tgz",
+            "integrity": "sha512-J0u7HkVl2nzSlhsiTOp4AmwcUQ3D+mGEEKfBy/7To5/y7F2OHwyLrXfrhR0SMgr4p5Lo+eaMVSeai24zUcBIxA==",
             "dev": true,
             "funding": [
                 {
@@ -464,9 +464,9 @@
             }
         },
         "node_modules/@csstools/css-tokenizer": {
-            "version": "4.0.0",
-            "resolved": "https://registry.npmjs.org/@csstools/css-tokenizer/-/css-tokenizer-4.0.0.tgz",
-            "integrity": "sha512-QxULHAm7cNu72w97JUNCBFODFaXpbDg+dP8b/oWFAZ2MTRppA3U00Y2L1HqaS4J6yBqxwa/Y3nMBaxVKbB/NsA==",
+            "version": "4.0.2",
+            "resolved": "https://registry.npmjs.org/@csstools/css-tokenizer/-/css-tokenizer-4.0.2.tgz",
+            "integrity": "sha512-OoKoR0f76dCY666JlcbhmVTs2drYj1GUXZTYTcbUgJjh9Nv41aFfZ21bPQTERm5+L5cBDo466NltB2lplS5GBw==",
             "dev": true,
             "funding": [
                 {
@@ -490,9 +490,9 @@
             "license": "MIT"
         },
         "node_modules/@exodus/bytes": {
-            "version": "1.15.1",
-            "resolved": "https://registry.npmjs.org/@exodus/bytes/-/bytes-1.15.1.tgz",
-            "integrity": "sha512-S6mL0yNB/Abt9Ei4tq8gDhcczc4S3+vQ4ra7vxnAf+YHC02srtqxKKZghx2Dq6p0e66THKwR6r8N6P95wEty7Q==",
+            "version": "1.16.0",
+            "resolved": "https://registry.npmjs.org/@exodus/bytes/-/bytes-1.16.0.tgz",
+            "integrity": "sha512-IcpW84uEn3N7ETtNZMlxKhfl6Pec8rUNGOTBtWbK1FKhJxIFAptZyVrvVRVBimAJxJCgc3PxepxkdWWG4DVzfA==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -553,9 +553,9 @@
             "license": "MIT"
         },
         "node_modules/@hookform/resolvers": {
-            "version": "5.9.0",
-            "resolved": "https://registry.npmjs.org/@hookform/resolvers/-/resolvers-5.9.0.tgz",
-            "integrity": "sha512-8sNo1IklGaONrsKzXjwZJNsPbccAXLXGX//G+VFEcQOviMtbvR8/fM6HWyA0qrjgpOYauwoodda53CQIWOZ7Ag==",
+            "version": "5.9.1",
+            "resolved": "https://registry.npmjs.org/@hookform/resolvers/-/resolvers-5.9.1.tgz",
+            "integrity": "sha512-7b7vsbraJxKgjVSA1Nur9tLwj539WGJUBLA7QNvXnFoT2pM5Z7G+6rlukk4B2/QrTZy6huRtH6wKeESPKuIr6w==",
             "license": "MIT",
             "dependencies": {
                 "@standard-schema/utils": "^0.3.0"
@@ -692,9 +692,9 @@
             }
         },
         "node_modules/@jridgewell/sourcemap-codec": {
-            "version": "1.5.5",
-            "resolved": "https://registry.npmjs.org/@jridgewell/sourcemap-codec/-/sourcemap-codec-1.5.5.tgz",
-            "integrity": "sha512-cYQ9310grqxueWbl+WuIUIaiUaDcj7WOq5fVhEljNVgRfOUhY9fy2zTvfoqWsnebh8Sl70VScFbICvJnLKB0Og==",
+            "version": "1.6.0",
+            "resolved": "https://registry.npmjs.org/@jridgewell/sourcemap-codec/-/sourcemap-codec-1.6.0.tgz",
+            "integrity": "sha512-T7jf+5zgsZHwNJ4lvQ7/aezbyk0nNX+zJVWpmHA7VYsEx7a7qr5Rg5IbtJFqkgze5Y2sruq1RUY8Q837Od7iFw==",
             "license": "MIT"
         },
         "node_modules/@jridgewell/trace-mapping": {
@@ -708,19 +708,19 @@
             }
         },
         "node_modules/@oxc-project/types": {
-            "version": "0.144.0",
-            "resolved": "https://registry.npmjs.org/@oxc-project/types/-/types-0.144.0.tgz",
-            "integrity": "sha512-nuhZIOLuI6TFQ32I/WnUx+SCPY7SdSKwgnFHydAuoS1+Z4BRcaP+RRJmGzl9lw+0OFF7UmaESf7KQRXaNLHypg==",
+            "version": "0.154.0",
+            "resolved": "https://registry.npmjs.org/@oxc-project/types/-/types-0.154.0.tgz",
+            "integrity": "sha512-KYOUGQFlLWR+s4QMV2Q9ko38TZm7EdO87Qm7rvZLqk/webse/cDjtyxKhg/47l0byCbs/k46LT8qc4PKjAikzA==",
             "dev": true,
             "license": "MIT",
             "funding": {
-                "url": "https://github.com/sponsors/Boshen"
+                "url": "https://github.com/sponsors/oxc-project"
             }
         },
         "node_modules/@oxlint/binding-android-arm-eabi": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm-eabi/-/binding-android-arm-eabi-1.78.0.tgz",
-            "integrity": "sha512-Bu819lmAfZMUHErrpe0cEWj3iaefuUODHSU8+UbXy67V/r7/7f4K3FL0NmbD85E+wiFLDYuhP8Zlv0XnVeXshw==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm-eabi/-/binding-android-arm-eabi-1.86.0.tgz",
+            "integrity": "sha512-63Ozq6yQn79B2UxjSZ9huJmI+3/ZPI7hxAe6TyFh9oQL447KnIMoffOdtog+h4KILbQr61ZRvFPW5gYbAUgpgQ==",
             "cpu": [
                 "arm"
             ],
@@ -735,9 +735,9 @@
             }
         },
         "node_modules/@oxlint/binding-android-arm64": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm64/-/binding-android-arm64-1.78.0.tgz",
-            "integrity": "sha512-CDfxZgB61B7buRdY2FJoAYYPPXCZ1EoC1LKscnC5dg3kjobdxiconvAvvN1BmHyW4PyFT3jRLDag/BY/roSNBQ==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm64/-/binding-android-arm64-1.86.0.tgz",
+            "integrity": "sha512-JdLGp44phbf/0Du236Dt06yfK6Qw8xhTFeDvHJdjk167r59OfP5+BL31mgMYVnswS8e+j6tFuccSY0QDC/lgCw==",
             "cpu": [
                 "arm64"
             ],
@@ -752,9 +752,9 @@
             }
         },
         "node_modules/@oxlint/binding-darwin-arm64": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-arm64/-/binding-darwin-arm64-1.78.0.tgz",
-            "integrity": "sha512-2Y2U9Ahrz+OO0Ej88f9SJYq51/jUBp1Mc7iZu0ukrbeeZ3gpRGfzIFnoqfHDY96xr0GEfNrPUBFEy0nN5aD7HA==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-arm64/-/binding-darwin-arm64-1.86.0.tgz",
+            "integrity": "sha512-h+vkOr4ik6KLFCXdtNVEj9xfnXfNUpPoF95QjORdhiSpLqQePzcN81kGHjAgsw1/G7WBWK5KsFKbI2UK8EyzMA==",
             "cpu": [
                 "arm64"
             ],
@@ -769,9 +769,9 @@
             }
         },
         "node_modules/@oxlint/binding-darwin-x64": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-x64/-/binding-darwin-x64-1.78.0.tgz",
-            "integrity": "sha512-rpych6eJq6m9jDRypTEaPD1xysaEW5h9+xuxhGK/QhOg+/xaqPZrCrTNoIl/f3nEjuJeCEmstNDlrE9rJi/3/g==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-x64/-/binding-darwin-x64-1.86.0.tgz",
+            "integrity": "sha512-wbglRuH5eKsp68keTOOeKDHU1astWSRYFsh2bwKQTAPb44rD6kVgzYI1ZrAJRTc6/7PH55ZXFCQx0rQXrj0UdA==",
             "cpu": [
                 "x64"
             ],
@@ -786,9 +786,9 @@
             }
         },
         "node_modules/@oxlint/binding-freebsd-x64": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-freebsd-x64/-/binding-freebsd-x64-1.78.0.tgz",
-            "integrity": "sha512-IcMGrQT3QizkOESUJd5et+rOhVqSkNDfNik1cvrKDqIbzqx9KMtRswpFgkCuNTSwylCFLKhGUu8KmqY1ZnC0Dg==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-freebsd-x64/-/binding-freebsd-x64-1.86.0.tgz",
+            "integrity": "sha512-yTQ7QSOlNfQsrfbeVweTiegQJLKPjUKgXp/JpGiFzza6Hp29S9LAoH77TM3L0RjK39iQRZB5lk5iq2t241Mfag==",
             "cpu": [
                 "x64"
             ],
@@ -803,9 +803,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm-gnueabihf": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.78.0.tgz",
-            "integrity": "sha512-/uLdoJ0IXE6vo/0f0LKjinQAp+re+VMaCWaNT8ENIv2EOCkSsc8SGaflXAuW0Jua2dq5+GLVWm1NQK7P3UFSNQ==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.86.0.tgz",
+            "integrity": "sha512-QYJGy0E2Tv8GAayyBIeHFTwQb8u+zrvrOYrifuDGZDr9ad5XsDhiMScpZymhS9fwWjqrgG2ZUwT4vpY0ISqp4Q==",
             "cpu": [
                 "arm"
             ],
@@ -820,9 +820,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm-musleabihf": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-1.78.0.tgz",
-            "integrity": "sha512-7xi4Wb/O8NRJhLoUXmDJMUVpNYvB5kefdhFU1Jb8rtae4QoXlTiLwI14X4YvAXVZLNZChP8m5qO9SQAlWQTbkQ==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-1.86.0.tgz",
+            "integrity": "sha512-oQo83CafLT8p3qh0AGkN0tSUIh5Hm63mfDsoqUmBQUBnSZLNBAbyRaAftfGY5a0cKZ34dG6jAtMYgcY5kZqt5g==",
             "cpu": [
                 "arm"
             ],
@@ -837,9 +837,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm64-gnu": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.78.0.tgz",
-            "integrity": "sha512-4hFW0+fVXa3OIh1Y4A5SPkmvI4wuuBSrCVKzOyE7PTjhc7yEqZ1pmvEEeS5Lj/MaqvegFxXyF33N+6jkehxdyg==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.86.0.tgz",
+            "integrity": "sha512-EM6wy5c2UM12qPb7iDJDBAZvHyfEJGH6iosFgaFiaRZpirz99//EHcUyD2KAskz07x1TULuiAtsojf4nvWWksw==",
             "cpu": [
                 "arm64"
             ],
@@ -857,9 +857,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm64-musl": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.78.0.tgz",
-            "integrity": "sha512-oC0mvsgBJjlMijSDEhx9KuvR9zYeHXceA9MjbuXB1F8NSR78Yj2unOBrstEvTVaq+pko+kuue6DajC00eqvTdg==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.86.0.tgz",
+            "integrity": "sha512-vCiUQb9ZNzZalxYRU4mlZwUqT5f+c7Sk9DwUOplWHtik3Dl4r3DVnUB5tBeRuTAUe6MUVCTylNW7TkkN8J1oTw==",
             "cpu": [
                 "arm64"
             ],
@@ -877,9 +877,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-ppc64-gnu": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.78.0.tgz",
-            "integrity": "sha512-XAllT5SUZS+ohjuZ3/5S0cwe0r7eboiuigeStCZ5DXRYx/2KVM2UvQXvAfyzXEimtQjAB7cDQ2YxDe2Zl2WNQQ==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.86.0.tgz",
+            "integrity": "sha512-T0AzE89yjTYmOhB/hb6i+rWTpe2mYt+xiguBhs9DEPIJTZ1H8OYqsE4VxJHHw2Wlq8Mztwvp2P8NV87ZOuhPRw==",
             "cpu": [
                 "ppc64"
             ],
@@ -897,9 +897,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-riscv64-gnu": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-1.78.0.tgz",
-            "integrity": "sha512-trucMER/0QtecoXvc1y/UVqE3kwJipDwrx4oHfj+nNm3dq2zjP44WT0CfHNDPM3G1DXIkx/gY6lAD21NSCZVhA==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-1.86.0.tgz",
+            "integrity": "sha512-s49r0K2f5Oc7fJoMUO1WkdhYK5Ob79uYRwWQ/XNoGysaOq3RUGmGUbHSuXiyydTTA+P9xEdDEnnlZVXiaSJhlw==",
             "cpu": [
                 "riscv64"
             ],
@@ -917,9 +917,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-riscv64-musl": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-1.78.0.tgz",
-            "integrity": "sha512-cm3O4F/HQbdzOUX5mKHqG5KDL6E5w0pnlZ+fbBy2rmLryPOowkuLagFHTopQsEIpjcaZoPOrL+BmmAytAG9HFg==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-1.86.0.tgz",
+            "integrity": "sha512-JIa2tYR8ayb3nvcMSZzn4O/xTy13S7MHllu7cBD+B5qDQXXSRy/Vwk1aNpiTjZmBJGwKCHOy/NvnY5Xcwg27uQ==",
             "cpu": [
                 "riscv64"
             ],
@@ -937,9 +937,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-s390x-gnu": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.78.0.tgz",
-            "integrity": "sha512-33wRf6HqGNsybJ3qX4cGaQN2ODPxNmc1rMa0mrTmx3eFq1VzOnvQooi9bIGVYakW8a/wmqVx1mgsUm8R2xfTiw==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.86.0.tgz",
+            "integrity": "sha512-XwXMyBsAuWZkhZU74UNcfQKr1CJJAKnS80dZzOnjl6A4fKcf91IjFgidegQugMHA5SN8ulwDXEDV1yPntjXgQQ==",
             "cpu": [
                 "s390x"
             ],
@@ -957,9 +957,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-x64-gnu": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.78.0.tgz",
-            "integrity": "sha512-rRdISSYegj6VganMZ9tjRjijowfHJ09IZU01i0toBAqr6n5LEtwHq2IeS4FjW2RoskOHlb6efB26H5izYb3GEQ==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.86.0.tgz",
+            "integrity": "sha512-C1WjukSyMnr66b+w1/tV8RFVv6d9v0MzDf4p9IxVXknqgmTHBgZh1pccN1eHzFr0b9Tbb3OXoPsAAdAuHAQfeA==",
             "cpu": [
                 "x64"
             ],
@@ -977,9 +977,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-x64-musl": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-musl/-/binding-linux-x64-musl-1.78.0.tgz",
-            "integrity": "sha512-GmsP4rW0xTL6u5CVdcDsaN5Fbc7hBc382Wmar1kttbnwSEviM+rSINKOMQ+UQ6iH+AGwC+8gaAiwu134Tgh6Lg==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-musl/-/binding-linux-x64-musl-1.86.0.tgz",
+            "integrity": "sha512-ap6KLmvC38c6MdYzsIh25cXQupqYvjd37tMNftzrX1DCtkX1Gcf2B+S2B17dD4lKa5c5gJog7DQJyDo82PBKyw==",
             "cpu": [
                 "x64"
             ],
@@ -997,9 +997,9 @@
             }
         },
         "node_modules/@oxlint/binding-openharmony-arm64": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-openharmony-arm64/-/binding-openharmony-arm64-1.78.0.tgz",
-            "integrity": "sha512-sy9yeYuADc8a+n4TLBayzMCZiHPW78DcIFVpOXTmdKHWQeM9xe5uzkqIIZmi326D5hY9XVwacipEB1p7tQjPAg==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-openharmony-arm64/-/binding-openharmony-arm64-1.86.0.tgz",
+            "integrity": "sha512-996Q9w/2GLwNyy5Djs39Jt09aFlr4b7TPhoj7dvo5FHmcyiF68nPz73HNc5UAYKIYeK+M9JzPQ4Wg1r1dXvP6A==",
             "cpu": [
                 "arm64"
             ],
@@ -1014,9 +1014,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-arm64-msvc": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.78.0.tgz",
-            "integrity": "sha512-rjc2hF1KfMi8fZj1X/m3AmnHbdsF3rL0v6KQg0Uc880Yb2khjz+3U14sfdZ7jWTpRnN1m1NQa/TT7uU9lJWPrA==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.86.0.tgz",
+            "integrity": "sha512-9uTCHYTknNkug5+46ViSoUMuOuGWK61D87QnblU6CXaWKJC630Z7dbls61vdHxya/cR2ycQZ6Mm6ckgF6Cag5g==",
             "cpu": [
                 "arm64"
             ],
@@ -1031,9 +1031,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-ia32-msvc": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-1.78.0.tgz",
-            "integrity": "sha512-zcuXFVrEFHIafRfkCQT8w/Xe41o07ozl/vwHq7p94vB29xVzsB0sZGYORU1jhcYKv3Lr0J3HbJ2T4fHH5rWmvA==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-1.86.0.tgz",
+            "integrity": "sha512-a47ga7EKVfMU8rO0i1m3mGwfNRj3FhQyt1d/ukO/E9u1HHF3KpR3tyb3VhuJBGEVPF8uR4exSyHUyx7xbE+uxw==",
             "cpu": [
                 "ia32"
             ],
@@ -1048,9 +1048,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-x64-msvc": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.78.0.tgz",
-            "integrity": "sha512-Sb5ocmLSuYeOuXd+CFOToGKp/gjXUEWDnvIGwhnh8aq8wY4TMmEnKnvbogSW7RdMZv77JSARduS7/gv+khYEjA==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.86.0.tgz",
+            "integrity": "sha512-az4dzifCRzES1crwu6pDFXzJTIanrdxXFL9TbiJWrx9LKcuacbR83aPvxDA1LKLNswi/RoqitC7Afcflhu3zBQ==",
             "cpu": [
                 "x64"
             ],
@@ -1065,13 +1065,13 @@
             }
         },
         "node_modules/@playwright/test": {
-            "version": "1.62.1",
-            "resolved": "https://registry.npmjs.org/@playwright/test/-/test-1.62.1.tgz",
-            "integrity": "sha512-DTcUc8qii+cpHvtOwggMtBRMjKZHXYWdw8syRYu2vtzuq4Wxphqq4NfCs5Zt44L6mA8rfDfj+PHnxFc/FeK6mQ==",
+            "version": "1.64.1",
+            "resolved": "https://registry.npmjs.org/@playwright/test/-/test-1.64.1.tgz",
+            "integrity": "sha512-IaYGml/nSOiZWROfPtuIL7neuu9qDOZ3TNvNljUIrhDMxiGTgPjzj/g9p9RxpS2tSepPDRY+UwAaEeiKtUvIAg==",
             "dev": true,
             "license": "Apache-2.0",
             "dependencies": {
-                "playwright": "1.62.1"
+                "playwright": "1.64.1"
             },
             "bin": {
                 "playwright": "cli.js"
@@ -1087,22 +1087,22 @@
             "license": "MIT"
         },
         "node_modules/@radix-ui/primitive": {
-            "version": "1.1.7",
-            "resolved": "https://registry.npmjs.org/@radix-ui/primitive/-/primitive-1.1.7.tgz",
-            "integrity": "sha512-rqWnm76nYT8HoNNqEjpgJ7Pw/DrBj5iBTrmEPo6HTX5+VJyBNOqTdv4g89G63HuR5g0AaENoAcH7Is5fF2kZ8Q==",
+            "version": "1.2.0",
+            "resolved": "https://registry.npmjs.org/@radix-ui/primitive/-/primitive-1.2.0.tgz",
+            "integrity": "sha512-KABY+VMIRPJL+Vyzv/335FEhXXD/xDv8BMb1kl48/aXJZMH0LtHCTx5ga5RnxaEP3nZHtmTLf1P9vanmFX46bw==",
             "license": "MIT"
         },
         "node_modules/@radix-ui/react-alert-dialog": {
-            "version": "1.1.23",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-alert-dialog/-/react-alert-dialog-1.1.23.tgz",
-            "integrity": "sha512-VAYOiQRqj3GPpYJE0I9J+X8Ip05cyVlNdKOFeiGS2Ou1HHGfpl0BxOyZm6nmVDyU+W+NF3/XLzmjHmVGydhwgA==",
+            "version": "1.2.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-alert-dialog/-/react-alert-dialog-1.2.1.tgz",
+            "integrity": "sha512-MWC4N7RY+qsbNrFNo7yQ9ZbdoZEW+B5DtpWxJfUnVCqcQxxqqg3qis3RMPTDbCNaTIdHJSn5XDkl9ZdVWXknLg==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.1.7",
+                "@radix-ui/primitive": "1.2.0",
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.2.2",
-                "@radix-ui/react-dialog": "1.1.23",
-                "@radix-ui/react-primitive": "2.1.10"
+                "@radix-ui/react-context": "1.3.0",
+                "@radix-ui/react-dialog": "1.3.1",
+                "@radix-ui/react-primitive": "2.2.0"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1120,12 +1120,12 @@
             }
         },
         "node_modules/@radix-ui/react-arrow": {
-            "version": "1.1.15",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-arrow/-/react-arrow-1.1.15.tgz",
-            "integrity": "sha512-v4zggRcjadnI+ClKDuijlQEW4tw3NoaeHc/PwpKnLoLLKNUG4InLegkstooLcRIUWCs+8L22dGURCVuFfOKfnA==",
+            "version": "1.1.17",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-arrow/-/react-arrow-1.1.17.tgz",
+            "integrity": "sha512-67jjcVvxjXCCStnTW3Z+M7jmaFMuMR7M2JgpDzH4w7JSRrikmzhjfYgP/09ECb8n7whnsgh1ifJ+Ie96qEj+pQ==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-primitive": "2.1.10"
+                "@radix-ui/react-primitive": "2.2.0"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1143,15 +1143,15 @@
             }
         },
         "node_modules/@radix-ui/react-avatar": {
-            "version": "1.2.6",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-avatar/-/react-avatar-1.2.6.tgz",
-            "integrity": "sha512-4ULOTJ/mqy2hT9GlWa/MFHxHSvH3nJzHnZM1waNsc5Bonv7i70aNenghXmD97S6OJ81ekXONGGt4nT1r0PfEdA==",
+            "version": "1.3.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-avatar/-/react-avatar-1.3.1.tgz",
+            "integrity": "sha512-ssZOkfQNkFpYVmCPQlr978xSaU7moSrGXdwg4j2Xs2WlGl/1KsSZtfpK+WnLnx0Rwll1BAh6oUrAy/uR31SBvQ==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.1.7",
-                "@radix-ui/react-context": "1.2.2",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-use-callback-ref": "1.1.4",
+                "@radix-ui/primitive": "1.2.0",
+                "@radix-ui/react-context": "1.3.0",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-use-callback-ref": "1.1.5",
                 "@radix-ui/react-use-is-hydrated": "0.1.3",
                 "@radix-ui/react-use-layout-effect": "1.1.4"
             },
@@ -1171,18 +1171,18 @@
             }
         },
         "node_modules/@radix-ui/react-checkbox": {
-            "version": "1.3.11",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-checkbox/-/react-checkbox-1.3.11.tgz",
-            "integrity": "sha512-Gnptr9pDDQxD3hgq2dtPbtrp/c2qH1mBwIzw3X/ivrMb2e1t0jMTi606fVEqFPaQR1ggXIVQWKj3P2WW9v7zGQ==",
+            "version": "1.4.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-checkbox/-/react-checkbox-1.4.1.tgz",
+            "integrity": "sha512-KWtwhh+98ML3seZ9vO9yRY2OwaQG90dCiDAxjpSNY2AaZ3Hik3B0dsk6m0ILywo/no3A9/SozadyPMNweVT8yw==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.1.7",
+                "@radix-ui/primitive": "1.2.0",
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.2.2",
-                "@radix-ui/react-presence": "1.1.10",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-use-controllable-state": "1.2.6",
-                "@radix-ui/react-use-size": "1.1.4"
+                "@radix-ui/react-context": "1.3.0",
+                "@radix-ui/react-presence": "1.1.11",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-use-controllable-state": "1.3.0",
+                "@radix-ui/react-use-size": "1.1.5"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1200,15 +1200,16 @@
             }
         },
         "node_modules/@radix-ui/react-collection": {
-            "version": "1.1.15",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-collection/-/react-collection-1.1.15.tgz",
-            "integrity": "sha512-9W+B9NPF0NaaPh/1NJd3+KqsnlLqU9H7T2rvww+fp+T/evVXdNAyYcnfRQZFOjkR1ajQp3yORlqnI8soawLvNA==",
+            "version": "1.2.0",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-collection/-/react-collection-1.2.0.tgz",
+            "integrity": "sha512-+yiQzqcc7Sy7/5s0jrMCjpPRFB3538VNrXPWdTLZhE/SCfgEws4aI6lHWN/vvcnyhHndROWBzqmqB4QBrITZ9Q==",
             "license": "MIT",
             "dependencies": {
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.2.2",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-slot": "1.3.3"
+                "@radix-ui/react-context": "1.3.0",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-slot": "1.5.0",
+                "@radix-ui/react-use-layout-effect": "1.1.4"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1241,9 +1242,9 @@
             }
         },
         "node_modules/@radix-ui/react-context": {
-            "version": "1.2.2",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-context/-/react-context-1.2.2.tgz",
-            "integrity": "sha512-RHCUGwKHDr0hDGg4X7ma4JG4/+12qxw8rkh5QKdDldlCvtja6nUx1Ef/8HVrJze81lEsgLQlqjzjGNHantgnQA==",
+            "version": "1.3.0",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-context/-/react-context-1.3.0.tgz",
+            "integrity": "sha512-v5AYEocMISkbJ+1fTXzZpiFv7NRr3D2WiYbLIKf+FkmJ8VkP6d503eV2n34MFussHXY1pcoq3yfJiQH77dc4Mg==",
             "license": "MIT",
             "peerDependencies": {
                 "@types/react": "*",
@@ -1256,23 +1257,23 @@
             }
         },
         "node_modules/@radix-ui/react-dialog": {
-            "version": "1.1.23",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-dialog/-/react-dialog-1.1.23.tgz",
-            "integrity": "sha512-Ksw4WeROkO4rC9k/onilX/Ao2Cr1ku1unMNH+XSCcP4jSXYu7HDsg9n4ojMjVb22XpYjAQ9qfrFlVbru1vXDUA==",
+            "version": "1.3.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-dialog/-/react-dialog-1.3.1.tgz",
+            "integrity": "sha512-+0E4qvVTwjAWra9sEhJ+9BTsvHE00zkUuNw1VGh7S+Gc13dfYk+S1PVQdchWDj+XYHhAai7Z7IpzXVDCGsDplg==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.1.7",
+                "@radix-ui/primitive": "1.2.0",
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.2.2",
-                "@radix-ui/react-dismissable-layer": "1.1.19",
-                "@radix-ui/react-focus-guards": "1.1.6",
-                "@radix-ui/react-focus-scope": "1.1.16",
+                "@radix-ui/react-context": "1.3.0",
+                "@radix-ui/react-dismissable-layer": "1.2.1",
+                "@radix-ui/react-focus-guards": "1.2.0",
+                "@radix-ui/react-focus-scope": "1.3.1",
                 "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-portal": "1.1.17",
-                "@radix-ui/react-presence": "1.1.10",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-slot": "1.3.3",
-                "@radix-ui/react-use-controllable-state": "1.2.6",
+                "@radix-ui/react-portal": "1.2.0",
+                "@radix-ui/react-presence": "1.1.11",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-slot": "1.5.0",
+                "@radix-ui/react-use-controllable-state": "1.3.0",
                 "@radix-ui/react-use-layout-effect": "1.1.4",
                 "aria-hidden": "^1.2.4",
                 "react-remove-scroll": "^2.7.2"
@@ -1293,9 +1294,9 @@
             }
         },
         "node_modules/@radix-ui/react-direction": {
-            "version": "1.1.4",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-direction/-/react-direction-1.1.4.tgz",
-            "integrity": "sha512-5pzg4FGQNpExhnhT2zlrP1wZFaYCd1K0nYWoFAdcYoYK868IEigqMX3B3f8yIoRlAhAeDWciLI6ZdCKHF9P4Vg==",
+            "version": "1.2.0",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-direction/-/react-direction-1.2.0.tgz",
+            "integrity": "sha512-FtRA52a/r+LKStFT+neLUm+8vSe7wbzkbQGGeU8ixFiwC8NU14Evoq9ATECqL3eGbcUzJR4fyfA4KkK/q6dfqg==",
             "license": "MIT",
             "peerDependencies": {
                 "@types/react": "*",
@@ -1308,15 +1309,15 @@
             }
         },
         "node_modules/@radix-ui/react-dismissable-layer": {
-            "version": "1.1.19",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-dismissable-layer/-/react-dismissable-layer-1.1.19.tgz",
-            "integrity": "sha512-8g4pfOL9HoKKLWGiypT+dphVqjFfmcXO5GBnhsG6zI+lxAx/8feQpr+1LSN8Re3hiZ+XkLNS4O9ztK11/LzQ6w==",
+            "version": "1.2.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-dismissable-layer/-/react-dismissable-layer-1.2.1.tgz",
+            "integrity": "sha512-KIfDcAsx+oVylFZ4xryVKusJUrLLhTQmfnJW4kwk4Km5myvhHCrj04hnWWUC166+xD4DHdH8tQGylwYX1h6+Pg==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.1.7",
+                "@radix-ui/primitive": "1.2.0",
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-use-callback-ref": "1.1.4",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-use-callback-ref": "1.1.5",
                 "@radix-ui/react-use-effect-event": "0.0.5"
             },
             "peerDependencies": {
@@ -1335,18 +1336,18 @@
             }
         },
         "node_modules/@radix-ui/react-dropdown-menu": {
-            "version": "2.1.24",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-dropdown-menu/-/react-dropdown-menu-2.1.24.tgz",
-            "integrity": "sha512-geq8l2rJkxvkXsT9RMgtUE3P8pITFpTsvYpbySi1IH4fZEABD/Gp85myayFgxk0ktljGMJnCbeFkyTusvSvv7g==",
+            "version": "2.2.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-dropdown-menu/-/react-dropdown-menu-2.2.1.tgz",
+            "integrity": "sha512-XsHcmYG2AcqnvTqrOXXWcMrhquEIlqucizuDH1MV/qMRW+DndpBCMvNeTRXOxqmG1H5j89M/+I0/34Zdd+zDcQ==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.1.7",
+                "@radix-ui/primitive": "1.2.0",
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.2.2",
+                "@radix-ui/react-context": "1.3.0",
                 "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-menu": "2.1.24",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-use-controllable-state": "1.2.6"
+                "@radix-ui/react-menu": "2.2.1",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-use-controllable-state": "1.3.0"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1364,9 +1365,9 @@
             }
         },
         "node_modules/@radix-ui/react-focus-guards": {
-            "version": "1.1.6",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-focus-guards/-/react-focus-guards-1.1.6.tgz",
-            "integrity": "sha512-RNOJjfZMTyBM6xYmV3IVGXkPjIhcBAuv48POevAXwrGJhkWZ9p1rFoIS1JFooPuT193AZmRsCPhpoVJxx6OPoQ==",
+            "version": "1.2.0",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-focus-guards/-/react-focus-guards-1.2.0.tgz",
+            "integrity": "sha512-MPm5R0iRGUDrDnPNxmLBkv+X7pN4XKzt+MbWJEuJQsH3NFH4omrbpXpucyYCCKTSt+na/ZxGhEWQrWTZ0285cA==",
             "license": "MIT",
             "peerDependencies": {
                 "@types/react": "*",
@@ -1379,14 +1380,14 @@
             }
         },
         "node_modules/@radix-ui/react-focus-scope": {
-            "version": "1.1.16",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-focus-scope/-/react-focus-scope-1.1.16.tgz",
-            "integrity": "sha512-wmRZ2WWLvmt6KHy2rNPOdPUjwq5xOHY02+m+udwJTn0aNIox/rkskAvJTyTLGhPK6KgrUjlJUJpgmx/+wFiFIQ==",
+            "version": "1.3.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-focus-scope/-/react-focus-scope-1.3.1.tgz",
+            "integrity": "sha512-ugeMhbXt4y5S2T1GnIqbWDKEN962PDwnX1fN0eKOOgf5f63Dh2mn8F1FUySlgW0iF6GiVsRF32DzuDIWTUyQJg==",
             "license": "MIT",
             "dependencies": {
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-use-callback-ref": "1.1.4"
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-use-callback-ref": "1.1.5"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1422,12 +1423,12 @@
             }
         },
         "node_modules/@radix-ui/react-label": {
-            "version": "2.1.15",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-label/-/react-label-2.1.15.tgz",
-            "integrity": "sha512-o/rdYEwZTTo5tjknnPeyQFU45kUC4i/XyeDPP+HGyi6XqpOP6Zf5Ya5vh/Yfe9Id5JiuWnnAx2XqIeD3UYZt0g==",
+            "version": "2.1.17",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-label/-/react-label-2.1.17.tgz",
+            "integrity": "sha512-xmj7MN/drx1oUAXkfiFIvyDmGNUIN/omGobvA5oAoNqu9zO2MkISYGZOkBcqSzs/UZXXwV+/3ACRE7q7mGcmkA==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-primitive": "2.1.10"
+                "@radix-ui/react-primitive": "2.2.0"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1445,27 +1446,27 @@
             }
         },
         "node_modules/@radix-ui/react-menu": {
-            "version": "2.1.24",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-menu/-/react-menu-2.1.24.tgz",
-            "integrity": "sha512-uW7RVuU6Lp/ZtfeY4b3kL32zccgEWvPv1+cf17ubYzHa9cL8AHokmk36cG/XEiH/smbQvumnieXX9j/e9RqJWA==",
+            "version": "2.2.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-menu/-/react-menu-2.2.1.tgz",
+            "integrity": "sha512-G34BsU90SBj5foYpz8pQqq/Q0Dlfyyl6KitWEfRwXC0QvfwhWNAwS49DWP2+rRJ0iwv20Z2Qx7Sk+T03bGo5JA==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.1.7",
-                "@radix-ui/react-collection": "1.1.15",
+                "@radix-ui/primitive": "1.2.0",
+                "@radix-ui/react-collection": "1.2.0",
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.2.2",
-                "@radix-ui/react-direction": "1.1.4",
-                "@radix-ui/react-dismissable-layer": "1.1.19",
-                "@radix-ui/react-focus-guards": "1.1.6",
-                "@radix-ui/react-focus-scope": "1.1.16",
+                "@radix-ui/react-context": "1.3.0",
+                "@radix-ui/react-direction": "1.2.0",
+                "@radix-ui/react-dismissable-layer": "1.2.1",
+                "@radix-ui/react-focus-guards": "1.2.0",
+                "@radix-ui/react-focus-scope": "1.3.1",
                 "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-popper": "1.3.7",
-                "@radix-ui/react-portal": "1.1.17",
-                "@radix-ui/react-presence": "1.1.10",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-roving-focus": "1.1.19",
-                "@radix-ui/react-slot": "1.3.3",
-                "@radix-ui/react-use-callback-ref": "1.1.4",
+                "@radix-ui/react-popper": "1.4.0",
+                "@radix-ui/react-portal": "1.2.0",
+                "@radix-ui/react-presence": "1.1.11",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-roving-focus": "1.2.1",
+                "@radix-ui/react-slot": "1.5.0",
+                "@radix-ui/react-use-callback-ref": "1.1.5",
                 "aria-hidden": "^1.2.4",
                 "react-remove-scroll": "^2.7.2"
             },
@@ -1485,25 +1486,26 @@
             }
         },
         "node_modules/@radix-ui/react-navigation-menu": {
-            "version": "1.2.22",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-navigation-menu/-/react-navigation-menu-1.2.22.tgz",
-            "integrity": "sha512-ou7iLEJ+yrhQndkkA4U21XIdS/CS45F4iXIkTZcb6/Ne9EMsOuDudVmCwmDnfFZZ+y1FZqXRNSIgBy+YMvZVZg==",
+            "version": "1.4.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-navigation-menu/-/react-navigation-menu-1.4.1.tgz",
+            "integrity": "sha512-XPPZjkeyCSMNNvt0FyDv/PUauG7Ow4GwHQ/XZSwW36F/TS7rR4HFTsXH8ewLnXTOLn3x96/pmTPNQIVoTX/86g==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.1.7",
-                "@radix-ui/react-collection": "1.1.15",
+                "@radix-ui/primitive": "1.2.0",
+                "@radix-ui/react-collection": "1.2.0",
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.2.2",
-                "@radix-ui/react-direction": "1.1.4",
-                "@radix-ui/react-dismissable-layer": "1.1.19",
+                "@radix-ui/react-context": "1.3.0",
+                "@radix-ui/react-direction": "1.2.0",
+                "@radix-ui/react-dismissable-layer": "1.2.1",
                 "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-presence": "1.1.10",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-use-callback-ref": "1.1.4",
-                "@radix-ui/react-use-controllable-state": "1.2.6",
+                "@radix-ui/react-presence": "1.1.11",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-slot": "1.5.0",
+                "@radix-ui/react-use-callback-ref": "1.1.5",
+                "@radix-ui/react-use-controllable-state": "1.3.0",
                 "@radix-ui/react-use-layout-effect": "1.1.4",
                 "@radix-ui/react-use-previous": "1.1.4",
-                "@radix-ui/react-visually-hidden": "1.2.11"
+                "@radix-ui/react-visually-hidden": "1.2.13"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1521,24 +1523,25 @@
             }
         },
         "node_modules/@radix-ui/react-popover": {
-            "version": "1.1.23",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-popover/-/react-popover-1.1.23.tgz",
-            "integrity": "sha512-mw58MrBlyHWFisTOYignD0vf/3gdcgAR+9of1s9G/38CbFiUwH1nCDkc0AUM9IrXFgN5Ue8n45j9WCgyM1sbiQ==",
+            "version": "1.3.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-popover/-/react-popover-1.3.1.tgz",
+            "integrity": "sha512-ZNxvXRx5W2Wos4fXCXb5lpdqN0Z5chf+mStOUOTr4ik7d+62MRvoe9rzCA/eGNg36lxXqSrKEKmwuZEcUrIstw==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.1.7",
+                "@radix-ui/primitive": "1.2.0",
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.2.2",
-                "@radix-ui/react-dismissable-layer": "1.1.19",
-                "@radix-ui/react-focus-guards": "1.1.6",
-                "@radix-ui/react-focus-scope": "1.1.16",
+                "@radix-ui/react-context": "1.3.0",
+                "@radix-ui/react-dismissable-layer": "1.2.1",
+                "@radix-ui/react-focus-guards": "1.2.0",
+                "@radix-ui/react-focus-scope": "1.3.1",
                 "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-popper": "1.3.7",
-                "@radix-ui/react-portal": "1.1.17",
-                "@radix-ui/react-presence": "1.1.10",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-slot": "1.3.3",
-                "@radix-ui/react-use-controllable-state": "1.2.6",
+                "@radix-ui/react-popper": "1.4.0",
+                "@radix-ui/react-portal": "1.2.0",
+                "@radix-ui/react-presence": "1.1.11",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-slot": "1.5.0",
+                "@radix-ui/react-use-controllable-state": "1.3.0",
+                "@radix-ui/react-use-layout-effect": "1.1.4",
                 "aria-hidden": "^1.2.4",
                 "react-remove-scroll": "^2.7.2"
             },
@@ -1558,20 +1561,20 @@
             }
         },
         "node_modules/@radix-ui/react-popper": {
-            "version": "1.3.7",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-popper/-/react-popper-1.3.7.tgz",
-            "integrity": "sha512-UsJrrd7w4wuKKTdvd/DNERVlwSlUcyXzjhyDwBk+3aPOsCjOY6ZSbxuw8E6lZTjjfP8Cpd0J8VVkrYUWyGYXyg==",
+            "version": "1.4.0",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-popper/-/react-popper-1.4.0.tgz",
+            "integrity": "sha512-yCWRvLeGv9Pz3+efwHqGPp70mZ56r3kfIgQVF56Oj2aAa4uP/Tb+IE59wNcc+758rctqbCKx4LbK8II/r7Bn0Q==",
             "license": "MIT",
             "dependencies": {
                 "@floating-ui/react-dom": "^2.0.0",
-                "@radix-ui/react-arrow": "1.1.15",
+                "@radix-ui/react-arrow": "1.1.17",
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.2.2",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-use-callback-ref": "1.1.4",
+                "@radix-ui/react-context": "1.3.0",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-use-callback-ref": "1.1.5",
                 "@radix-ui/react-use-layout-effect": "1.1.4",
                 "@radix-ui/react-use-rect": "1.1.4",
-                "@radix-ui/react-use-size": "1.1.4",
+                "@radix-ui/react-use-size": "1.1.5",
                 "@radix-ui/rect": "1.1.3"
             },
             "peerDependencies": {
@@ -1590,12 +1593,12 @@
             }
         },
         "node_modules/@radix-ui/react-portal": {
-            "version": "1.1.17",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-portal/-/react-portal-1.1.17.tgz",
-            "integrity": "sha512-vKQLcWypUnwZVvfV7UkGahH2g6ySe8M8R+zYBwPrv5byZ9QAW6cQVvNKo7GgmD+p8aYb6D9JBuvy8/WhOno2wQ==",
+            "version": "1.2.0",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-portal/-/react-portal-1.2.0.tgz",
+            "integrity": "sha512-StX7xXnaRU41VvFtMm9zlhVGz8XF6GmWWTXftkQaY+tqVkbs/R9UmAp5mLzHHapk5hM9RMZQvO/3usyIP/g42g==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-primitive": "2.1.10",
+                "@radix-ui/react-primitive": "2.2.0",
                 "@radix-ui/react-use-layout-effect": "1.1.4"
             },
             "peerDependencies": {
@@ -1614,9 +1617,9 @@
             }
         },
         "node_modules/@radix-ui/react-presence": {
-            "version": "1.1.10",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-presence/-/react-presence-1.1.10.tgz",
-            "integrity": "sha512-3wyzCQ6+ubRA+D4uv9m95JYLXxmOHp05qjrkjeA7uKHHtjpPggQzc6DAb0URl7j67oR0K2foO4ip27TiX037Bw==",
+            "version": "1.1.11",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-presence/-/react-presence-1.1.11.tgz",
+            "integrity": "sha512-Z7/atlkab36Z8hm+V8zYc79r0W+tiOB1o0tun1By94JyadkekLQmtEAnBSP9XKXBNQsStoStS4+gX10JpS5akA==",
             "license": "MIT",
             "dependencies": {
                 "@radix-ui/react-use-layout-effect": "1.1.4"
@@ -1637,12 +1640,12 @@
             }
         },
         "node_modules/@radix-ui/react-primitive": {
-            "version": "2.1.10",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-primitive/-/react-primitive-2.1.10.tgz",
-            "integrity": "sha512-MucOnzh6hR5mid6VpkbglRAMYMjKLqRnGBbjXkzjK52fuQDd1qbkx78a5P40mkcnVXJdEVxm26E9OPAiUq7nBg==",
+            "version": "2.2.0",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-primitive/-/react-primitive-2.2.0.tgz",
+            "integrity": "sha512-HCTSPMNqv55Qk0IX4geJbpyXazmqulcimwuyjxTkKi29v+QZbG2Zho9BnbBq4YS2PF+KlNb2CXoLz66uUmblkg==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-slot": "1.3.3"
+                "@radix-ui/react-slot": "1.5.0"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1660,20 +1663,20 @@
             }
         },
         "node_modules/@radix-ui/react-roving-focus": {
-            "version": "1.1.19",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-roving-focus/-/react-roving-focus-1.1.19.tgz",
-            "integrity": "sha512-V9jI6hDjT7l3jsCQD9bLNvDLM3tH/gdbOTp7Tefp3hbbgCGQoK7tUvrWiRlcoBHIZ809ElXwNQwVo0B98LuTXQ==",
+            "version": "1.2.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-roving-focus/-/react-roving-focus-1.2.1.tgz",
+            "integrity": "sha512-UwraORzVUeEPMclhO1p0vz0qI+TbdDLO9i+FiOqhJyHKwdpCRCck9yVEscUnAMIzCiuNoQa8D4A9bIpOPXGt6Q==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.1.7",
-                "@radix-ui/react-collection": "1.1.15",
+                "@radix-ui/primitive": "1.2.0",
+                "@radix-ui/react-collection": "1.2.0",
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.2.2",
-                "@radix-ui/react-direction": "1.1.4",
+                "@radix-ui/react-context": "1.3.0",
+                "@radix-ui/react-direction": "1.2.0",
                 "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-use-callback-ref": "1.1.4",
-                "@radix-ui/react-use-controllable-state": "1.2.6",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-use-callback-ref": "1.1.5",
+                "@radix-ui/react-use-controllable-state": "1.3.0",
                 "@radix-ui/react-use-is-hydrated": "0.1.3",
                 "@radix-ui/react-use-layout-effect": "1.1.4"
             },
@@ -1693,19 +1696,20 @@
             }
         },
         "node_modules/@radix-ui/react-scroll-area": {
-            "version": "1.2.18",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-scroll-area/-/react-scroll-area-1.2.18.tgz",
-            "integrity": "sha512-Zn5Cd171wxsO3Dfg8HaW6RifTb9CYTKQJHs/G4+LN1GfmJpaQMZQyQxMprVPHpaz7QY4l9BxK2JwQuzHsXC8nA==",
+            "version": "1.4.0",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-scroll-area/-/react-scroll-area-1.4.0.tgz",
+            "integrity": "sha512-CFrLqHNejWq5FhKAcj9V/WPGRsol76HBQto81NdOBVFEOqIEkJkKIJt0Z824A/9hHLCtoiR/Kw3euRgzXP2pxg==",
             "license": "MIT",
             "dependencies": {
                 "@radix-ui/number": "1.1.3",
-                "@radix-ui/primitive": "1.1.7",
+                "@radix-ui/primitive": "1.2.0",
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.2.2",
-                "@radix-ui/react-direction": "1.1.4",
-                "@radix-ui/react-presence": "1.1.10",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-use-callback-ref": "1.1.4",
+                "@radix-ui/react-context": "1.3.0",
+                "@radix-ui/react-direction": "1.2.0",
+                "@radix-ui/react-presence": "1.1.11",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-slot": "1.5.0",
+                "@radix-ui/react-use-callback-ref": "1.1.5",
                 "@radix-ui/react-use-layout-effect": "1.1.4"
             },
             "peerDependencies": {
@@ -1724,31 +1728,30 @@
             }
         },
         "node_modules/@radix-ui/react-select": {
-            "version": "2.3.7",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-select/-/react-select-2.3.7.tgz",
-            "integrity": "sha512-WFGImkmbzcfxeIwq/+4HvRN0pizBwbwQUED4I13ezQsDdfl38ZntN6TmR8XaSzPBqoCToe8rF75j6NPNDSzhbg==",
+            "version": "2.4.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-select/-/react-select-2.4.1.tgz",
+            "integrity": "sha512-888ZwW0Md6GyptuqYABRX9nLKgoYfcooCyBBvVaX5Jp3e+8Jp2i4Zo/Uy50Hm+Ysn2JfloQXstW4U36w8teVtg==",
             "license": "MIT",
             "dependencies": {
                 "@radix-ui/number": "1.1.3",
-                "@radix-ui/primitive": "1.1.7",
-                "@radix-ui/react-collection": "1.1.15",
+                "@radix-ui/primitive": "1.2.0",
+                "@radix-ui/react-collection": "1.2.0",
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.2.2",
-                "@radix-ui/react-direction": "1.1.4",
-                "@radix-ui/react-dismissable-layer": "1.1.19",
-                "@radix-ui/react-focus-guards": "1.1.6",
-                "@radix-ui/react-focus-scope": "1.1.16",
+                "@radix-ui/react-context": "1.3.0",
+                "@radix-ui/react-direction": "1.2.0",
+                "@radix-ui/react-dismissable-layer": "1.2.1",
+                "@radix-ui/react-focus-guards": "1.2.0",
+                "@radix-ui/react-focus-scope": "1.3.1",
                 "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-popper": "1.3.7",
-                "@radix-ui/react-portal": "1.1.17",
-                "@radix-ui/react-presence": "1.1.10",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-slot": "1.3.3",
-                "@radix-ui/react-use-callback-ref": "1.1.4",
-                "@radix-ui/react-use-controllable-state": "1.2.6",
+                "@radix-ui/react-popper": "1.4.0",
+                "@radix-ui/react-portal": "1.2.0",
+                "@radix-ui/react-presence": "1.1.11",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-slot": "1.5.0",
+                "@radix-ui/react-use-callback-ref": "1.1.5",
+                "@radix-ui/react-use-controllable-state": "1.3.0",
                 "@radix-ui/react-use-layout-effect": "1.1.4",
-                "@radix-ui/react-use-previous": "1.1.4",
-                "@radix-ui/react-visually-hidden": "1.2.11",
+                "@radix-ui/react-visually-hidden": "1.2.13",
                 "aria-hidden": "^1.2.4",
                 "react-remove-scroll": "^2.7.2"
             },
@@ -1768,12 +1771,12 @@
             }
         },
         "node_modules/@radix-ui/react-separator": {
-            "version": "1.1.15",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-separator/-/react-separator-1.1.15.tgz",
-            "integrity": "sha512-jOLO4lssEzWpoDu7G+Ze4VjwMRUBt291pnZD0gmalREZipnTX3wadQo7Fy48GCTfe14/YRN6rw/rOJqrE85Wxw==",
+            "version": "1.2.0",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-separator/-/react-separator-1.2.0.tgz",
+            "integrity": "sha512-1jUAap0wZEqVP05Ou7kJgRxe/W+Qftng+rUNWGa0qkKbv9r5pWTG3E7a3ELKo2eJoHKMECnzuYrZpSyO1YgcYQ==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-primitive": "2.1.10"
+                "@radix-ui/react-primitive": "2.2.0"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1791,9 +1794,9 @@
             }
         },
         "node_modules/@radix-ui/react-slot": {
-            "version": "1.3.3",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-slot/-/react-slot-1.3.3.tgz",
-            "integrity": "sha512-qx7oqnYbxnK9kYI9m317qmFmEgo6ywqWvbTogdj7cL9p3/yx4M48p7Rnw5z3H890cL/ow/EeWJsuTykeZVXP5Q==",
+            "version": "1.5.0",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-slot/-/react-slot-1.5.0.tgz",
+            "integrity": "sha512-tyYd9ddPXAysAbdbD9eYxgwpCSv6f3PncqVSNKQFSR5lcJVLz3cb/pANDoYrLiHBpXv7skortyUgGUWsYuPPFQ==",
             "license": "MIT",
             "dependencies": {
                 "@radix-ui/react-compose-refs": "1.1.5"
@@ -1809,17 +1812,17 @@
             }
         },
         "node_modules/@radix-ui/react-switch": {
-            "version": "1.3.7",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-switch/-/react-switch-1.3.7.tgz",
-            "integrity": "sha512-48tB/4dn2UVLBCYhTu9AuR63IHl73l/qLbLgxd86noTUor4/K4LFDAcYjK+isP5313qxaFpjPVogE7+Y0/V3Kw==",
+            "version": "1.4.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-switch/-/react-switch-1.4.1.tgz",
+            "integrity": "sha512-NpBGwc40rY02ZmSvuyeKk0Bvc8ZsNeTMi4qHvJ+ZH4EiYCv0zIXEgdCW4bVdzgIUeP9xxbLJSxKOUfqITYNmkA==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.1.7",
+                "@radix-ui/primitive": "1.2.0",
                 "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.2.2",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-use-controllable-state": "1.2.6",
-                "@radix-ui/react-use-size": "1.1.4"
+                "@radix-ui/react-context": "1.3.0",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-use-controllable-state": "1.3.0",
+                "@radix-ui/react-use-size": "1.1.5"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1837,19 +1840,19 @@
             }
         },
         "node_modules/@radix-ui/react-tabs": {
-            "version": "1.1.21",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-tabs/-/react-tabs-1.1.21.tgz",
-            "integrity": "sha512-UKxJlZid7FVtsk/WTxj4i4uSEgj2Au+KBbS7SQyTlzMhhn+86Cz3tISZdTa87bfEfcuvZezf2ZsxD4xuEKtkog==",
+            "version": "1.2.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-tabs/-/react-tabs-1.2.1.tgz",
+            "integrity": "sha512-hRoJlode+hg5ZNlR+3tkfkUliIybdTpD5lkAvHQ9yaXseGf7XVO9Ib2GPEIOuaJJbo7YWYbNpDDRfo8Dhf6/xA==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.1.7",
-                "@radix-ui/react-context": "1.2.2",
-                "@radix-ui/react-direction": "1.1.4",
+                "@radix-ui/primitive": "1.2.0",
+                "@radix-ui/react-context": "1.3.0",
+                "@radix-ui/react-direction": "1.2.0",
                 "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-presence": "1.1.10",
-                "@radix-ui/react-primitive": "2.1.10",
-                "@radix-ui/react-roving-focus": "1.1.19",
-                "@radix-ui/react-use-controllable-state": "1.2.6"
+                "@radix-ui/react-presence": "1.1.11",
+                "@radix-ui/react-primitive": "2.2.0",
+                "@radix-ui/react-roving-focus": "1.2.1",
+                "@radix-ui/react-use-controllable-state": "1.3.0"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1867,10 +1870,13 @@
             }
         },
         "node_modules/@radix-ui/react-use-callback-ref": {
-            "version": "1.1.4",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-callback-ref/-/react-use-callback-ref-1.1.4.tgz",
-            "integrity": "sha512-R6OUY2e2fA6Yn6s+VSx5KBV6Nx8LQEhu+cz7LCej18rQ1HLyg9PSC9jP/ZNx0o6FAIK9c0F1kHylzSxKsdlkrQ==",
+            "version": "1.1.5",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-callback-ref/-/react-use-callback-ref-1.1.5.tgz",
+            "integrity": "sha512-Y5GBf4NKeADoXI1geiMlMuMoURT3k9MizzzKhGb/m55H94aGigZ01PIpkvsO6lML13BA6XYAXSJ6gza7vTn5nw==",
             "license": "MIT",
+            "dependencies": {
+                "@radix-ui/react-use-layout-effect": "1.1.4"
+            },
             "peerDependencies": {
                 "@types/react": "*",
                 "react": "^16.8 || ^17.0 || ^18.0 || ^19.0 || ^19.0.0-rc"
@@ -1882,12 +1888,12 @@
             }
         },
         "node_modules/@radix-ui/react-use-controllable-state": {
-            "version": "1.2.6",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-controllable-state/-/react-use-controllable-state-1.2.6.tgz",
-            "integrity": "sha512-uEQJGT97ZA/TgP/Hydw47lHu+/vQj6z/0jA+WeTbK1o9Rx45GImjpD0tc3W5ad3D6XTSR6e1yEO0FvGq6WQfVQ==",
+            "version": "1.3.0",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-controllable-state/-/react-use-controllable-state-1.3.0.tgz",
+            "integrity": "sha512-TAcBI7bw2ljYCbv4+zuTSd6zICu8pRt6SDN2vJ/Z06K2MXh6I9WYFe/A9ovlFDtR5HVHGm5iDxDoABm/++dbKg==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.1.7",
+                "@radix-ui/primitive": "1.2.0",
                 "@radix-ui/react-use-effect-event": "0.0.5",
                 "@radix-ui/react-use-layout-effect": "1.1.4"
             },
@@ -1983,9 +1989,9 @@
             }
         },
         "node_modules/@radix-ui/react-use-size": {
-            "version": "1.1.4",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-size/-/react-use-size-1.1.4.tgz",
-            "integrity": "sha512-D3anSY15EJoxrihpsXI6SMrmmonnQtR2ni7arO+Lfdg3O95b9hNXxONk8jA5C8ANdF/h5HMAxejgs8PWJ6rlhw==",
+            "version": "1.1.5",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-size/-/react-use-size-1.1.5.tgz",
+            "integrity": "sha512-V1McDQkMGzgivwqdu7u96APs7oi0Jvj9LTzgq3WWrDZqxWdAqU9yZnZQqk5OizGFR8badUQwZsrlao7MOlWYOA==",
             "license": "MIT",
             "dependencies": {
                 "@radix-ui/react-use-layout-effect": "1.1.4"
@@ -2001,12 +2007,12 @@
             }
         },
         "node_modules/@radix-ui/react-visually-hidden": {
-            "version": "1.2.11",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-visually-hidden/-/react-visually-hidden-1.2.11.tgz",
-            "integrity": "sha512-NFS86RYYZb4/exihaESBGOpMJFz8MGLAfu3mOBSGByVnVPC9JPASfYubxd/8KbkQK0sYAv8lVQDEQukDX/qXvQ==",
+            "version": "1.2.13",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-visually-hidden/-/react-visually-hidden-1.2.13.tgz",
+            "integrity": "sha512-feijiN1oPk4rck4u9Dm9tsU4mT6Wp9oeEEhaz1WUEs1VuqLf8xzsFG+Qk+uWq6TnMH9O+WRECRg0NftyP9E4Fw==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-primitive": "2.1.10"
+                "@radix-ui/react-primitive": "2.2.0"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -2029,10 +2035,27 @@
             "integrity": "sha512-JtyZR+mqgBibTo8xea3B6ZRmzZiM/YeVBtUkas6zMuXjAlfIFIW2FgqeM9eLyvEaYX66vr6DJMK+4U6LV0KhNw==",
             "license": "MIT"
         },
+        "node_modules/@rolldown/binding-android-arm-eabi": {
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm-eabi/-/binding-android-arm-eabi-1.2.14.tgz",
+            "integrity": "sha512-aWR+XKH9+rW7m5fWq/5360J3mHycrx/o6xZM2DQFdJnTMdyP7/WzxPjhtLbVWdKo2y612/4U1bWqb3HQhiF7vg==",
+            "cpu": [
+                "arm"
+            ],
+            "dev": true,
+            "license": "MIT",
+            "optional": true,
+            "os": [
+                "android"
+            ],
+            "engines": {
+                "node": "^20.19.0 || >=22.12.0"
+            }
+        },
         "node_modules/@rolldown/binding-android-arm64": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm64/-/binding-android-arm64-1.2.4.tgz",
-            "integrity": "sha512-jHC2cnyKz5xU2fhECtFl8OZ83cYNt13GZQD+0uMJ/X3o+ijmd56okHhTUwxVSHPx1IRVIJEZ1/1pPzeLCU6XKA==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm64/-/binding-android-arm64-1.2.14.tgz",
+            "integrity": "sha512-QiVxHofl6A8lQU7WAtOUY4QMVZXohxwz7WJJoeh8NBEUyKfIkMRKhYyq8az/1RypNiIXzNTtiS6KwHz0erxYRQ==",
             "cpu": [
                 "arm64"
             ],
@@ -2047,9 +2070,9 @@
             }
         },
         "node_modules/@rolldown/binding-darwin-arm64": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-arm64/-/binding-darwin-arm64-1.2.4.tgz",
-            "integrity": "sha512-Dc5mPD8F5F/FS8i01syd7FTF6yB2fVthH/TRkjwJkzUK6EpoxHtqvZQP5Zwq80/5z19TWYHIg1KOHboCgVx/aQ==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-arm64/-/binding-darwin-arm64-1.2.14.tgz",
+            "integrity": "sha512-lTQOzHuBIooh3jIr5XINQkjPGEuGy+Dsy0meXDr6Sjty0b99kYgGh4uBC/8mJX1T0kC8d6S0aPP1Y+bHkh6aBw==",
             "cpu": [
                 "arm64"
             ],
@@ -2064,9 +2087,9 @@
             }
         },
         "node_modules/@rolldown/binding-darwin-x64": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-x64/-/binding-darwin-x64-1.2.4.tgz",
-            "integrity": "sha512-fpDm4oBo6SqLvWUYCmFhdde3U9KH2fRNNMeAnAPAIwxRL345xutL0EtEUcuoxsoazdJGv/MuDBQHlCDrtbvqOg==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-x64/-/binding-darwin-x64-1.2.14.tgz",
+            "integrity": "sha512-hyMKEGatjmBYCs/Q4sbIcL/GqpFEqsX3wc+HYVQ/85A4rxc1o7rPm4DUI4GV4k/h0ITddwFSGpqQunI14GXjTA==",
             "cpu": [
                 "x64"
             ],
@@ -2081,9 +2104,9 @@
             }
         },
         "node_modules/@rolldown/binding-freebsd-x64": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-freebsd-x64/-/binding-freebsd-x64-1.2.4.tgz",
-            "integrity": "sha512-rSJoreDE/HoIzoaib6MTp5jQtCTdMHKIvItAKT/ImS6Y6Ww76oUaeMyp4Vc/fAgd/ehji068IxetHXAnqUwN9A==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-freebsd-x64/-/binding-freebsd-x64-1.2.14.tgz",
+            "integrity": "sha512-u371GbXoVXrEgP20PwzoGNOdAOqAMhzo19JzzY+V4YmmnC+DTOoqdbMu+O+54emM59Mik/UdrtWgcuEDKWRPKA==",
             "cpu": [
                 "x64"
             ],
@@ -2098,9 +2121,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-arm-gnueabihf": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.2.4.tgz",
-            "integrity": "sha512-/jm8OGHgn7oGaJu3i/qZI9spUGcJ+y/lk43ttQ/iO1tOd9NissG6o97bighBCiL+BKRngmcDuR6ikfwYdJmVuQ==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.2.14.tgz",
+            "integrity": "sha512-BqwKsdZQf6EqVWr8fv2MrDYzAvOZ7+NYFSJESRGs87fkseEhs0TU9TXgRJTkZoRRkxTizyEg1LKUXfU3/78uqg==",
             "cpu": [
                 "arm"
             ],
@@ -2115,9 +2138,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-arm64-gnu": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.2.4.tgz",
-            "integrity": "sha512-tIP06BeD9EqvECBrPZ+sqdPlYrT+aYaAiu1wYziVx5elRK/ftm33JxVDy2bXGbr6J0CrtirCkR87/X5a2euEng==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.2.14.tgz",
+            "integrity": "sha512-SD9kY8M009x/7s57Z1dgUVlP5+uYBgKQK0Tkr1WIWngrtUJmRCW1RJFMY7QDla2khXhmg2i5Io7MUjcmZNZ/KQ==",
             "cpu": [
                 "arm64"
             ],
@@ -2135,9 +2158,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-arm64-musl": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.2.4.tgz",
-            "integrity": "sha512-Ql1Q0EQqVThvn9VAVlwNzsUvbSFtCMGjLpRRi4pk5i7NZZ4n5ISiLMjHYtus4VQ2PvkSw24zyaCVsiS+sXPj1w==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.2.14.tgz",
+            "integrity": "sha512-BJ2CL19M6uuWesMgnqJzgxoI+N+eV7b0A9O9vLV42y+gitC41fNa8KElau1tHVzuLWX5GzEuxMPhAO0tQXQMkg==",
             "cpu": [
                 "arm64"
             ],
@@ -2155,9 +2178,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-ppc64-gnu": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.2.4.tgz",
-            "integrity": "sha512-GjbjXD4XXfN19D0LZNbmiCBUoDiRACsYHr0yaIbbn8aFsXjHZifcYqu/W5Er5X2X990WjHXFrxarn5chzItorQ==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.2.14.tgz",
+            "integrity": "sha512-4+Kl8daPV8NDHaD7mfCcc1pRM+Qg7ab8DyMm5FG5WoZgv4h2i3KFN1CybYBNbQqmuYm7ftJLvmMI1eHYJ22S/Q==",
             "cpu": [
                 "ppc64"
             ],
@@ -2175,9 +2198,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-s390x-gnu": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.2.4.tgz",
-            "integrity": "sha512-p5WR0NOwaRmJ/B1b6IjEFLLivwEsf3PrdBIhRbhTCQisbo2SvHHpG4ELB/+FgQNnB88LTOF86upmJmbvZdQ2lw==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.2.14.tgz",
+            "integrity": "sha512-V/h8ePq1fKDrmtFMz6xcCN3DKvuvMRrwwD1q0PkBeeo4DpK64biaKvqWGVxqCeYKqeRk7gE7/iKPxLCn08O97A==",
             "cpu": [
                 "s390x"
             ],
@@ -2195,9 +2218,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-x64-gnu": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.2.4.tgz",
-            "integrity": "sha512-4/GyVjmhR+Tc6HLJvwc1sOhPqAZtySiSMesOZyX6JQ5XBxoTDEMKQzvo07NIK6nTon/SivlZqvhzvuVBNQhObQ==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.2.14.tgz",
+            "integrity": "sha512-WxalXzgrLVpKC93xfpaJ3gCXUWzeCr+FRCbDVD2mUAy4L6Vo3lNVz0epUEUpxPWJkLNYUwM4OSIikv36OJ9mLg==",
             "cpu": [
                 "x64"
             ],
@@ -2215,9 +2238,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-x64-musl": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-musl/-/binding-linux-x64-musl-1.2.4.tgz",
-            "integrity": "sha512-l9eeLsCNvPpmSXUej0etw/J1eqV0Jj1D5G/xG6YTijmE6dkv6E2QezgWbTfQk63v952DPqrjOCoiqxq7Bw0YUQ==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-musl/-/binding-linux-x64-musl-1.2.14.tgz",
+            "integrity": "sha512-3G3tnAmTpdk9jO3GQtyHXqeFD2SlecfTws/Y3M2mmj9nMBwwuLT4kur8sZKeu7ENUHSpVO3cIsm5A52LEWWwlg==",
             "cpu": [
                 "x64"
             ],
@@ -2235,9 +2258,9 @@
             }
         },
         "node_modules/@rolldown/binding-openharmony-arm64": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-openharmony-arm64/-/binding-openharmony-arm64-1.2.4.tgz",
-            "integrity": "sha512-e0F355MSTMm3+UOqtV3L24gFUp2N5m1f8L/7d56deik6va+AXdrt9F8LbzGpeWGWRbZEDq4m8NVnJDeBtf9DZg==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-openharmony-arm64/-/binding-openharmony-arm64-1.2.14.tgz",
+            "integrity": "sha512-qyr5XiNGxm2ytx17vvtcJ9nXn6v1gENETi503bJx3OGwZ1tSonj7BosxbMa/xeAfSl5iS9X6KjEWYXLu6v1L7Q==",
             "cpu": [
                 "arm64"
             ],
@@ -2252,9 +2275,9 @@
             }
         },
         "node_modules/@rolldown/binding-win32-arm64-msvc": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.2.4.tgz",
-            "integrity": "sha512-AWLi0uBRYh6QlE7OKhiz+phZC0qwtij2QZmhmOdsLdFn64m7oMpooE9ICE3lhm9xMb4SpDo2WbHcxX1iFLFtqw==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.2.14.tgz",
+            "integrity": "sha512-oA4o5o0S2yB199YyYXDzKUv1Z56Rc+mgOjwm7Z/vJ9Z8igiDPYvoOuDyo6g7AK/ZaF09nPhDKVnGBcYHO11GXA==",
             "cpu": [
                 "arm64"
             ],
@@ -2269,9 +2292,9 @@
             }
         },
         "node_modules/@rolldown/binding-win32-x64-msvc": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.2.4.tgz",
-            "integrity": "sha512-UwSDJOg3dqCAejWdxclJjCsh3Qq4vLYMDxmyHqo1btz3stK2VqgwNd3mm5tuIwzSlGIQ/1H9Hr+Zn09mrezNqQ==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.2.14.tgz",
+            "integrity": "sha512-9mE94bf2GZUaR/fUSXCMpBoWkctu421Mi0ORpm4zqfbkjKep7RxzPFa5etcGs5h+2KApoWBOA/hAJa/7saGgEQ==",
             "cpu": [
                 "x64"
             ],
@@ -2292,13 +2315,6 @@
             "dev": true,
             "license": "MIT"
         },
-        "node_modules/@standard-schema/spec": {
-            "version": "1.1.0",
-            "resolved": "https://registry.npmjs.org/@standard-schema/spec/-/spec-1.1.0.tgz",
-            "integrity": "sha512-l2aFy5jALhniG5HgqrD6jXLi/rUWrKvqN/qJx6yoJsgKhblVd+iqqU4RCXavm/jPityDo5TCvKMnpjKnOriy0w==",
-            "devOptional": true,
-            "license": "MIT"
-        },
         "node_modules/@standard-schema/utils": {
             "version": "0.3.0",
             "resolved": "https://registry.npmjs.org/@standard-schema/utils/-/utils-0.3.0.tgz",
@@ -2634,12 +2650,12 @@
             }
         },
         "node_modules/@tanstack/react-store": {
-            "version": "0.11.1",
-            "resolved": "https://registry.npmjs.org/@tanstack/react-store/-/react-store-0.11.1.tgz",
-            "integrity": "sha512-HaIGKI3YLmjBYIvy5DFDY23oNaYZIsTZfngey07Uh5iLVJgM3bIGCnZeOFOqzjFld9JHWcaHJnasD/bKoGKwJQ==",
+            "version": "0.11.2",
+            "resolved": "https://registry.npmjs.org/@tanstack/react-store/-/react-store-0.11.2.tgz",
+            "integrity": "sha512-oj5O5DmiMWE+ih+SioX2ayC1kbK7d3fpLx0B75fPJr9nY3zU+hoW010yr64qXsY/9fyiLVE2bn5mGNV3owm8RQ==",
             "license": "MIT",
             "dependencies": {
-                "@tanstack/store": "0.11.1",
+                "@tanstack/store": "0.11.2",
                 "use-sync-external-store": "^1.6.0"
             },
             "funding": {
@@ -2652,13 +2668,13 @@
             }
         },
         "node_modules/@tanstack/react-table": {
-            "version": "9.1.2",
-            "resolved": "https://registry.npmjs.org/@tanstack/react-table/-/react-table-9.1.2.tgz",
-            "integrity": "sha512-YQPZFJ1nIi/bjjwsPZVouABgahDcl7Gdm33CdTStUJBn0DjEVJ2uhSTVmIoWt9MVKdQziXGAsXipSzy949Hygg==",
+            "version": "9.3.1",
+            "resolved": "https://registry.npmjs.org/@tanstack/react-table/-/react-table-9.3.1.tgz",
+            "integrity": "sha512-E6Ya5TnY6EaGyZYIUqig/29Lr/gJSAubQkLJFqiWkUl5nRCr0Xr9hvJot+NiRTtG+TzGxHTiqUW3bnLtQxlHug==",
             "license": "MIT",
             "dependencies": {
-                "@tanstack/react-store": "^0.11.0",
-                "@tanstack/table-core": "9.1.2"
+                "@tanstack/react-store": "^0.11.2",
+                "@tanstack/table-core": "9.3.1"
             },
             "engines": {
                 "node": ">=20"
@@ -2672,9 +2688,9 @@
             }
         },
         "node_modules/@tanstack/store": {
-            "version": "0.11.1",
-            "resolved": "https://registry.npmjs.org/@tanstack/store/-/store-0.11.1.tgz",
-            "integrity": "sha512-mzTOBhypOuDJAy/D8n2MfUZ1HFkXnmSETviRyhqEC8LUE7/IZQExOTxMANj3KjTofYTkFNpBY67qaVrT41YccA==",
+            "version": "0.11.2",
+            "resolved": "https://registry.npmjs.org/@tanstack/store/-/store-0.11.2.tgz",
+            "integrity": "sha512-sJ4mjol8uQsHV0gOJzzjwXfh2Fwm+Sz0+8deqiTm4jGbMdjzNSW+xZCFm0kUa870uhd8yi+DpKnZb5Kc4apa0Q==",
             "license": "MIT",
             "funding": {
                 "type": "github",
@@ -2682,12 +2698,12 @@
             }
         },
         "node_modules/@tanstack/table-core": {
-            "version": "9.1.2",
-            "resolved": "https://registry.npmjs.org/@tanstack/table-core/-/table-core-9.1.2.tgz",
-            "integrity": "sha512-ONpWQeass1sfg80CWF1NSwQ8r3GiqxA2lT/EdqIcrDEPZ0Z+0mM94eQoFYLPN0Kztzj8TQVb2+PrSZSItqA61g==",
+            "version": "9.3.1",
+            "resolved": "https://registry.npmjs.org/@tanstack/table-core/-/table-core-9.3.1.tgz",
+            "integrity": "sha512-zQvlxSNi2qGM3L4jh85Z6hqMfdIR5qOfD9KHOU32nuKFJGN0RlJ7UvV1lsPb1fPVhpFYI0VP3jJGxLdLDpTKjQ==",
             "license": "MIT",
             "dependencies": {
-                "@tanstack/store": "^0.11.0"
+                "@tanstack/store": "^0.11.2"
             },
             "engines": {
                 "node": ">=20"
@@ -2698,9 +2714,9 @@
             }
         },
         "node_modules/@testing-library/dom": {
-            "version": "10.4.1",
-            "resolved": "https://registry.npmjs.org/@testing-library/dom/-/dom-10.4.1.tgz",
-            "integrity": "sha512-o4PXJQidqJl82ckFaXUeoAW+XysPLauYI43Abki5hABd853iMhitooc6znOnczgbTYmEP6U6/y1ZyKAIsvMKGg==",
+            "version": "10.4.2",
+            "resolved": "https://registry.npmjs.org/@testing-library/dom/-/dom-10.4.2.tgz",
+            "integrity": "sha512-yzr2S9HyAIdhz2/6qHgbs665Q7PKVcDF05vsOlHPxG1mo36gKVesdYVeDLnXgfjJ03CrKRk08knc6+E/9m8v2Q==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -2718,9 +2734,9 @@
             }
         },
         "node_modules/@testing-library/react": {
-            "version": "16.3.2",
-            "resolved": "https://registry.npmjs.org/@testing-library/react/-/react-16.3.2.tgz",
-            "integrity": "sha512-XU5/SytQM+ykqMnAnvB2umaJNIOsLF3PVv//1Ew4CTcpz0/BRyy/af40qqrt7SjKpDdT1saBMc42CUok5gaw+g==",
+            "version": "16.3.3",
+            "resolved": "https://registry.npmjs.org/@testing-library/react/-/react-16.3.3.tgz",
+            "integrity": "sha512-Uo193NgQbPMz6lrrhtRQQFcMC6Re/ELLFbbuVL30WDlZxlpZf9/lMHTAVxPRLw1q1iu9OJmR1c2BLiENRstdBg==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -2825,25 +2841,25 @@
             "license": "MIT"
         },
         "node_modules/@types/luxon": {
-            "version": "3.7.4",
-            "resolved": "https://registry.npmjs.org/@types/luxon/-/luxon-3.7.4.tgz",
-            "integrity": "sha512-V536ZAd6ZJztrrBlLcDFaaZrXNAL2E5uGmssWf/dpSiLkmkLScXUYhUBnWPmtW+cIqnNHzf6//TCMpIc9SCRRQ==",
+            "version": "3.7.6",
+            "resolved": "https://registry.npmjs.org/@types/luxon/-/luxon-3.7.6.tgz",
+            "integrity": "sha512-6KSjliQAXK8ZLgFQO4B7iE4Rpf/B3rItzCFuXezBY/XIAGxOdLd7vRNK9/StRPwiS/yJsVbB7HKpW46B8tcEuQ==",
             "license": "MIT"
         },
         "node_modules/@types/node": {
-            "version": "26.2.0",
-            "resolved": "https://registry.npmjs.org/@types/node/-/node-26.2.0.tgz",
-            "integrity": "sha512-5IviulTZeRNp2vAJ514cc/HUlY5nZ9fCbq9DMyC52BrhFZACo3nI0R7qBxhQmo/d27NFe96ur/b7Wwxklda+kg==",
+            "version": "26.6.5",
+            "resolved": "https://registry.npmjs.org/@types/node/-/node-26.6.5.tgz",
+            "integrity": "sha512-uMzsv9stDdofIZBx4UGh4Z9ZgXnGC9seRDscilBcTHAeOFk67MZg/k9bWVfO+bk4qZmG+l52hRnLwUiH2LnJTg==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "undici-types": "~8.3.0"
+                "undici-types": "~8.9.0"
             }
         },
         "node_modules/@types/react": {
-            "version": "19.2.18",
-            "resolved": "https://registry.npmjs.org/@types/react/-/react-19.2.18.tgz",
-            "integrity": "sha512-AnzbBERsrLKtk2XSfTbYRLjQPdy116Sty4q+T+Bp3IC4l6jNBvreVPAHmpq9qhXQM7CXZPjLVmGMw9sy+hxQ3w==",
+            "version": "19.3.0",
+            "resolved": "https://registry.npmjs.org/@types/react/-/react-19.3.0.tgz",
+            "integrity": "sha512-N0rFCuH9YoxG9/m61l9MfpJKfmLOVU0em7ipIz6TRgSSkvReLB9vL85GB+yr8Bs5leqpvg96JSwF4ZS1s4viQg==",
             "devOptional": true,
             "license": "MIT",
             "dependencies": {
@@ -2851,13 +2867,13 @@
             }
         },
         "node_modules/@types/react-dom": {
-            "version": "19.2.4",
-            "resolved": "https://registry.npmjs.org/@types/react-dom/-/react-dom-19.2.4.tgz",
-            "integrity": "sha512-Bsc+QHgp+P/F02XDzNCY9jnZNCUuLki36KT7VKrTXXLdHf+vHMNZnW1rVu5DNW/rCK+fya3DATySbLM4yhtKUw==",
+            "version": "19.3.0",
+            "resolved": "https://registry.npmjs.org/@types/react-dom/-/react-dom-19.3.0.tgz",
+            "integrity": "sha512-ZI7bU42mZXXKHn/qNLEw2IrbiINU7X5+vfgdixBHkCNpYWXjKgfQ/P+uyGb5CjOLB9UcnTeg3rylQtV2hym44Q==",
             "devOptional": true,
             "license": "MIT",
             "peerDependencies": {
-                "@types/react": "^19.2.0"
+                "@types/react": "^19.3.0"
             }
         },
         "node_modules/@types/swagger-schema-official": {
@@ -3196,9 +3212,9 @@
             }
         },
         "node_modules/@vitejs/plugin-react": {
-            "version": "6.0.5",
-            "resolved": "https://registry.npmjs.org/@vitejs/plugin-react/-/plugin-react-6.0.5.tgz",
-            "integrity": "sha512-BOVzne/NL162sMdResB25mUv+vWMF5NoAjNf09TeGlE7ZpszZWSD3winycicLJw72yeVsoCn/2kOhEuCvEShMA==",
+            "version": "6.1.2",
+            "resolved": "https://registry.npmjs.org/@vitejs/plugin-react/-/plugin-react-6.1.2.tgz",
+            "integrity": "sha512-fhJNGUdscQa4HkI0xFxwonWyhnVReCPDbXI7FH7jmzpnVCrFQI7PRrhWecO263610vOrs9tr2Y4xcf8uAdFxbw==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -3210,6 +3226,7 @@
             "peerDependencies": {
                 "@rolldown/plugin-babel": "^0.1.7 || ^0.2.0",
                 "babel-plugin-react-compiler": "^1.0.0",
+                "oxc-transform-react": "^0.152.0",
                 "vite": "^8.0.0"
             },
             "peerDependenciesMeta": {
@@ -3218,43 +3235,29 @@
                 },
                 "babel-plugin-react-compiler": {
                     "optional": true
+                },
+                "oxc-transform-react": {
+                    "optional": true
                 }
             }
         },
-        "node_modules/@vitest/expect": {
-            "version": "4.1.10",
-            "resolved": "https://registry.npmjs.org/@vitest/expect/-/expect-4.1.10.tgz",
-            "integrity": "sha512-YsCn+qAk1GWjQOWFEsEcL2gNQ0zmVmQu3T03qP6UyjhtmdtwtbuI+DASn/7iQB3HGTXkdBwGddzxPlmiql5vlA==",
-            "dev": true,
-            "license": "MIT",
-            "dependencies": {
-                "@standard-schema/spec": "^1.1.0",
-                "@types/chai": "^5.2.2",
-                "@vitest/spy": "4.1.10",
-                "@vitest/utils": "4.1.10",
-                "chai": "^6.2.2",
-                "tinyrainbow": "^3.1.0"
-            },
-            "funding": {
-                "url": "https://opencollective.com/vitest"
-            }
-        },
         "node_modules/@vitest/mocker": {
-            "version": "4.1.10",
-            "resolved": "https://registry.npmjs.org/@vitest/mocker/-/mocker-4.1.10.tgz",
-            "integrity": "sha512-v0xaezt+DKEmKfaxg133ldzADrwLGd7Ze1MfQQTYfvs8OqZIwbxyxaYURivwV7sWy5fqn3rH5uOrSp07bp44Ow==",
+            "version": "5.0.4",
+            "resolved": "https://registry.npmjs.org/@vitest/mocker/-/mocker-5.0.4.tgz",
+            "integrity": "sha512-tqAlrYWce4iUxhr3ncNohejtCTOcHeE8XWrSNZY3OhPoDn01yeGv+gnaBy64ATp7o6pb03eIbBAjzmibpc9vIQ==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@vitest/spy": "4.1.10",
+                "@jridgewell/trace-mapping": "0.3.31",
+                "@vitest/spy": "5.0.4",
                 "estree-walker": "^3.0.3",
-                "magic-string": "^0.30.21"
+                "magic-string": "^1.4.3"
             },
             "funding": {
                 "url": "https://opencollective.com/vitest"
             },
             "peerDependencies": {
-                "msw": "^2.4.9",
+                "msw": "^2.4.9 || ^3.0.0",
                 "vite": "^6.0.0 || ^7.0.0 || ^8.0.0"
             },
             "peerDependenciesMeta": {
@@ -3266,74 +3269,26 @@
                 }
             }
         },
-        "node_modules/@vitest/pretty-format": {
-            "version": "4.1.10",
-            "resolved": "https://registry.npmjs.org/@vitest/pretty-format/-/pretty-format-4.1.10.tgz",
-            "integrity": "sha512-W1HsjSH4MXQ9YfmmhLAoIYf1HRfekQCGngeIgcei6MP5QQGWUe0gkopdZQaVCFO+JDJMrAJGwa5pRpNpvy4P8Q==",
-            "dev": true,
-            "license": "MIT",
-            "dependencies": {
-                "tinyrainbow": "^3.1.0"
-            },
-            "funding": {
-                "url": "https://opencollective.com/vitest"
-            }
-        },
-        "node_modules/@vitest/runner": {
-            "version": "4.1.10",
-            "resolved": "https://registry.npmjs.org/@vitest/runner/-/runner-4.1.10.tgz",
-            "integrity": "sha512-IKI6kpIH+LmpROplyLwBBaCfMgOZOMsygVa6BARD6ahA04VRuJSa6OaVG7kRvSEMD870Vd91rSSw0eegtWyLGg==",
+        "node_modules/@vitest/mocker/node_modules/magic-string": {
+            "version": "1.4.3",
+            "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-1.4.3.tgz",
+            "integrity": "sha512-z12OxmaPGE0F4xlpGdjuAUckipLpQlTAuAmyGhNoD7ODpYUzvDfvtxUbjM/jwznyP178oju/KDdyi220wNJ0RQ==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@vitest/utils": "4.1.10",
-                "pathe": "^2.0.3"
-            },
-            "funding": {
-                "url": "https://opencollective.com/vitest"
-            }
-        },
-        "node_modules/@vitest/snapshot": {
-            "version": "4.1.10",
-            "resolved": "https://registry.npmjs.org/@vitest/snapshot/-/snapshot-4.1.10.tgz",
-            "integrity": "sha512-xRkfOT1qpTAi/Ti4Y1LtfRc3kEuqxGw59eN2jN9pRWMtS/XDevekhcFSqvQqjUNGksfjMJu3Y+oJ+4Ypn2OaJw==",
-            "dev": true,
-            "license": "MIT",
-            "dependencies": {
-                "@vitest/pretty-format": "4.1.10",
-                "@vitest/utils": "4.1.10",
-                "magic-string": "^0.30.21",
-                "pathe": "^2.0.3"
-            },
-            "funding": {
-                "url": "https://opencollective.com/vitest"
+                "@jridgewell/sourcemap-codec": "^1.6.0"
             }
         },
         "node_modules/@vitest/spy": {
-            "version": "4.1.10",
-            "resolved": "https://registry.npmjs.org/@vitest/spy/-/spy-4.1.10.tgz",
-            "integrity": "sha512-PLf/Ugvoq5wO/b4rwYCR1h2PSIdXz7wnkQFMiUpLdtM7l6pqVFcQIBEHyT1+l+cj7mNwAfZHzqXqDyjvOuwbDw==",
+            "version": "5.0.4",
+            "resolved": "https://registry.npmjs.org/@vitest/spy/-/spy-5.0.4.tgz",
+            "integrity": "sha512-MZKk/gSkm2q+ICobMxCpH1mA+cCAWm8WV7UhxlqGjq/sJ3AGc1BqFOs5CRVXxH78wQtme9q/NAAgBquj4AcyMw==",
             "dev": true,
             "license": "MIT",
             "funding": {
                 "url": "https://opencollective.com/vitest"
             }
         },
-        "node_modules/@vitest/utils": {
-            "version": "4.1.10",
-            "resolved": "https://registry.npmjs.org/@vitest/utils/-/utils-4.1.10.tgz",
-            "integrity": "sha512-fy9am/HWxbaGt/Sawrp90vt6Y6jQwf1RX77cz3uwoJwJVMli/e1IEwRPnMNJ7vKfPTwo0diXifkpPvwH9v7nGA==",
-            "dev": true,
-            "license": "MIT",
-            "dependencies": {
-                "@vitest/pretty-format": "4.1.10",
-                "convert-source-map": "^2.0.0",
-                "tinyrainbow": "^3.1.0"
-            },
-            "funding": {
-                "url": "https://opencollective.com/vitest"
-            }
-        },
         "node_modules/@xterm/addon-fit": {
             "version": "0.11.0",
             "resolved": "https://registry.npmjs.org/@xterm/addon-fit/-/addon-fit-0.11.0.tgz",
@@ -3444,9 +3399,9 @@
             }
         },
         "node_modules/autoprefixer": {
-            "version": "10.5.4",
-            "resolved": "https://registry.npmjs.org/autoprefixer/-/autoprefixer-10.5.4.tgz",
-            "integrity": "sha512-MaU0U/za7N3r6brxD4YB/l4NSrFzLPlANv6wEuQVaIPlD3L4W9rFcQPbL/EilY9BHhHvhfcz3gInDLrEtWT4EA==",
+            "version": "10.6.1",
+            "resolved": "https://registry.npmjs.org/autoprefixer/-/autoprefixer-10.6.1.tgz",
+            "integrity": "sha512-cL1Qz6ADZhcEbny/8HPfe99J6HhNoYtpX2LFLIbhgGE7Q1hlQVkYFdetDN7Id3KiQxhDrHwzlHr/YQCnZ8+xSA==",
             "dev": true,
             "funding": [
                 {
@@ -3464,8 +3419,8 @@
             ],
             "license": "MIT",
             "dependencies": {
-                "browserslist": "^4.28.6",
-                "caniuse-lite": "^1.0.30001806",
+                "browserslist": "^4.28.9",
+                "caniuse-lite": "^1.0.30001810",
                 "fraction.js": "^5.3.4",
                 "picocolors": "^1.1.1",
                 "postcss-value-parser": "^4.2.0"
@@ -3487,9 +3442,9 @@
             "license": "MIT"
         },
         "node_modules/baseline-browser-mapping": {
-            "version": "2.11.14",
-            "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.14.tgz",
-            "integrity": "sha512-JyJ954WzuIR8/FFzX0o5krdSTrBAkcCSRfWSleRsIHSWV+cZe2FI1PKggVkFke1hBldRs+LRxUczzE9iPmgZww==",
+            "version": "2.11.28",
+            "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.28.tgz",
+            "integrity": "sha512-br0LOmjJqr6Rt4AEkadbcNf67Zpo7EPwKsWbjnRrJIa1QYFHQBqM4C7F2WTbV8ahTEcg1Eo+Y0aWjjORInYFyA==",
             "dev": true,
             "license": "Apache-2.0",
             "bin": {
@@ -3500,9 +3455,9 @@
             }
         },
         "node_modules/bidi-js": {
-            "version": "1.0.3",
-            "resolved": "https://registry.npmjs.org/bidi-js/-/bidi-js-1.0.3.tgz",
-            "integrity": "sha512-RKshQI1R3YQ+n9YJz2QQ147P66ELpa1FQEg20Dk8oW9t2KgLbpDLLp9aGZ7y8WHSshDknG0bknqGw5/tyCs5tw==",
+            "version": "1.1.0",
+            "resolved": "https://registry.npmjs.org/bidi-js/-/bidi-js-1.1.0.tgz",
+            "integrity": "sha512-fX1Onk0tdVPC7obPWB5EbJ1z7NVhLq4m2xZLq2YXBkxzMXIGRpNMU88n0EPgWseKl12J7zXs7qrDxPK4sRs2fg==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -3510,18 +3465,18 @@
             }
         },
         "node_modules/brace-expansion": {
-            "version": "2.1.4",
-            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-2.1.4.tgz",
-            "integrity": "sha512-hGfVzPxthbf3+2yjg/RBs60cB0FhqBS/zvdV/4wn4/BmN0bNMMHPc4V/BbFieqf1TKAGGAHnY4eSjajCl0f2Xg==",
+            "version": "2.1.7",
+            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-2.1.7.tgz",
+            "integrity": "sha512-uZbew1NqdmPDTMJ8ah1y+b+9QEJrfkXFk3RcTQw3X0jW/xRUvFKsg1CfQdSYGdTbXZWExtU3J3ccxtnfw1Fi0g==",
             "license": "MIT",
             "dependencies": {
                 "balanced-match": "^1.0.0"
             }
         },
         "node_modules/browserslist": {
-            "version": "4.28.8",
-            "resolved": "https://registry.npmjs.org/browserslist/-/browserslist-4.28.8.tgz",
-            "integrity": "sha512-V2NpofLblG64mfOtSgDhOJESZEGogzDMBv/q+W6oc4LXWP/q75eOXoOaaOu1EOadB9U4Bwx/e0yzbvwKH8zalA==",
+            "version": "4.29.3",
+            "resolved": "https://registry.npmjs.org/browserslist/-/browserslist-4.29.3.tgz",
+            "integrity": "sha512-1R4kiYKXGViqEN0CnoDrXc1StD9niAwu+j2dukWzrD4bJgsD4lDmEp0CRbc6E/vYJIfTHwPmwyaKtVSudICdPA==",
             "dev": true,
             "funding": [
                 {
@@ -3539,11 +3494,11 @@
             ],
             "license": "MIT",
             "dependencies": {
-                "baseline-browser-mapping": "^2.11.12",
-                "caniuse-lite": "^1.0.30001809",
-                "electron-to-chromium": "^1.5.402",
-                "node-releases": "^2.0.53",
-                "update-browserslist-db": "^1.3.0"
+                "baseline-browser-mapping": "^2.11.26",
+                "caniuse-lite": "^1.0.30001813",
+                "electron-to-chromium": "^1.5.439",
+                "node-releases": "^2.0.57",
+                "update-browserslist-db": "^1.3.3"
             },
             "bin": {
                 "browserslist": "cli.js"
@@ -3589,9 +3544,9 @@
             "license": "MIT"
         },
         "node_modules/caniuse-lite": {
-            "version": "1.0.30001809",
-            "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001809.tgz",
-            "integrity": "sha512-xxWVywk6a6Arlk+hymeycyn/VgqEfLDxupvhH/xiY5SJ/18kmi9o6MiO320DCUzypORHLtvh0I4i04tUhCNHNQ==",
+            "version": "1.0.30001816",
+            "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001816.tgz",
+            "integrity": "sha512-+8Yx7BXCoqk6IF8yTicjfUR6D/ldJzdlsodlEOiOSPmhK844WIgk67/zIQaGAOxNkZyyvBlrRFnLvqKIoqbAFw==",
             "dev": true,
             "funding": [
                 {
@@ -3610,9 +3565,9 @@
             "license": "CC-BY-4.0"
         },
         "node_modules/chai": {
-            "version": "6.2.2",
-            "resolved": "https://registry.npmjs.org/chai/-/chai-6.2.2.tgz",
-            "integrity": "sha512-NUPRluOfOiTKBKvWPtSD4PhFvWCqOi0BGStNWs57X9js7XGTprSmFoz5F0tWhR4WPjNeR9jXqdC7/UpSJTnlRg==",
+            "version": "6.3.0",
+            "resolved": "https://registry.npmjs.org/chai/-/chai-6.3.0.tgz",
+            "integrity": "sha512-XWAtwJ6OHO+tj0EKCs0Y2UamnyOxseZWltU4x2U2wh8g4AigdjwvtUjvLP2tqkA/avxHEtzxNaqGq/YGNwckKg==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -3731,13 +3686,6 @@
                 "node": "^14.18.0 || >=16.10.0"
             }
         },
-        "node_modules/convert-source-map": {
-            "version": "2.0.0",
-            "resolved": "https://registry.npmjs.org/convert-source-map/-/convert-source-map-2.0.0.tgz",
-            "integrity": "sha512-Kvp459HrV2FEJ1CAsi1Ku+MY3kasH19TFykTz2xWmMeq6bk2NU3XXvfJ+Q61m0xktWwt+1HSYf3JZsTms3aRJg==",
-            "dev": true,
-            "license": "MIT"
-        },
         "node_modules/cookie": {
             "version": "1.1.1",
             "resolved": "https://registry.npmjs.org/cookie/-/cookie-1.1.1.tgz",
@@ -3779,32 +3727,17 @@
             "license": "MIT"
         },
         "node_modules/data-urls": {
-            "version": "7.0.0",
-            "resolved": "https://registry.npmjs.org/data-urls/-/data-urls-7.0.0.tgz",
-            "integrity": "sha512-23XHcCF+coGYevirZceTVD7NdJOqVn+49IHyxgszm+JIiHLoB2TkmPtsYkNWT1pvRSGkc35L6NHs0yHkN2SumA==",
+            "version": "8.0.0",
+            "resolved": "https://registry.npmjs.org/data-urls/-/data-urls-8.0.0.tgz",
+            "integrity": "sha512-JQUCCK+/CAGbGGx618PlFZMXH81Jtj7t73CHv9dd/zVWvxgGT2zLFRjnKb+Ng46GIwcy+f7f88qd4duqllK+WQ==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
                 "whatwg-mimetype": "^5.0.0",
-                "whatwg-url": "^16.0.0"
-            },
-            "engines": {
-                "node": "^20.19.0 || ^22.12.0 || >=24.0.0"
-            }
-        },
-        "node_modules/data-urls/node_modules/whatwg-url": {
-            "version": "16.0.1",
-            "resolved": "https://registry.npmjs.org/whatwg-url/-/whatwg-url-16.0.1.tgz",
-            "integrity": "sha512-1to4zXBxmXHV3IiSSEInrreIlu02vUOvrhxJJH5vcxYTBDAx51cqZiKdyTxlecdKNSjj8EcxGBxNf6Vg+945gw==",
-            "dev": true,
-            "license": "MIT",
-            "dependencies": {
-                "@exodus/bytes": "^1.11.0",
-                "tr46": "^6.0.0",
-                "webidl-conversions": "^8.0.1"
+                "whatwg-url": "^17.1.2"
             },
             "engines": {
-                "node": "^20.19.0 || ^22.12.0 || >=24.0.0"
+                "node": "^22.14.0 || >=24.0.0"
             }
         },
         "node_modules/date-fns": {
@@ -3818,9 +3751,9 @@
             }
         },
         "node_modules/dayjs": {
-            "version": "1.11.21",
-            "resolved": "https://registry.npmjs.org/dayjs/-/dayjs-1.11.21.tgz",
-            "integrity": "sha512-98IT+HOahAisibz/yjKbzuOBwYcjJ7BCLPzARyHiyEBmRz4fatF+KPJszEHXsGYjUG234aH/cOjW1wwTbKUZlA==",
+            "version": "1.11.23",
+            "resolved": "https://registry.npmjs.org/dayjs/-/dayjs-1.11.23.tgz",
+            "integrity": "sha512-QDTCU0M0MxR3hQfnlDJfwekQiaanm1ubOD231u73WBckQ/fsamwRLiE2GBz6D3a/xF1NgfiDLJjXBa1hYOYTtQ==",
             "dev": true,
             "license": "MIT"
         },
@@ -3894,9 +3827,9 @@
             "license": "MIT"
         },
         "node_modules/dompurify": {
-            "version": "3.4.13",
-            "resolved": "https://registry.npmjs.org/dompurify/-/dompurify-3.4.13.tgz",
-            "integrity": "sha512-2vmYIoqjze2d+kakP8S/nS5shfsl587kzwEjcGlTdiksUVgFHnFCsLYDVj/JNqJVOQZGSYBTmuycv0PodwmnMQ==",
+            "version": "3.4.17",
+            "resolved": "https://registry.npmjs.org/dompurify/-/dompurify-3.4.17.tgz",
+            "integrity": "sha512-B/pSlYVHQ58kqISD/yDjuJ1yfzI34m1gF4lAod2bwSRhiN4K5Cl3H8Af7hqB2PmTL911tdEudnnXn5FnhRoz0w==",
             "dev": true,
             "license": "(MPL-2.0 OR Apache-2.0)",
             "optionalDependencies": {
@@ -3917,9 +3850,9 @@
             }
         },
         "node_modules/electron-to-chromium": {
-            "version": "1.5.407",
-            "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.407.tgz",
-            "integrity": "sha512-4R8XgQOdfxexCd/u63lRm6wCHjECwI45MV9wxAs2ggtfWe2hwlo1ql97jKsju2IcJ+jFSTwBssyYoiWhh7mauQ==",
+            "version": "1.5.456",
+            "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.456.tgz",
+            "integrity": "sha512-8hboqI6xesozteFb8aa7OGknvxUtTeRJLz0FoePysUEh/oWbddykIGdgpEJRbPRg/nIMfBf2DFos+H2MtvJl2A==",
             "dev": true,
             "license": "ISC"
         },
@@ -3931,9 +3864,9 @@
             "license": "MIT"
         },
         "node_modules/enhanced-resolve": {
-            "version": "5.24.5",
-            "resolved": "https://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-5.24.5.tgz",
-            "integrity": "sha512-L1l8TNvomm6UVW5B253AGxQagSQr+vGwhMlrrfRS2qmhx46AMpMVJKQYLvWYbysTMY8VoicOvzHzoHMbyzB+4A==",
+            "version": "5.26.0",
+            "resolved": "https://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-5.26.0.tgz",
+            "integrity": "sha512-9vhedylFonb2YGogzUKX6+Ja72gOJbN1QHAqdrvqLwhdl/QWbKopzoUC9EbQNVsAns/bx/4uyqalrQAoy1IByw==",
             "license": "MIT",
             "dependencies": {
                 "graceful-fs": "^4.2.4",
@@ -3944,9 +3877,9 @@
             }
         },
         "node_modules/entities": {
-            "version": "8.0.0",
-            "resolved": "https://registry.npmjs.org/entities/-/entities-8.0.0.tgz",
-            "integrity": "sha512-zwfzJecQ/Uej6tusMqwAqU/6KL2XaB2VZ2Jg54Je6ahNBGNH6Ek6g3jjNCF0fG9EWQKGZNddNjU5F1ZQn/sBnA==",
+            "version": "8.1.0",
+            "resolved": "https://registry.npmjs.org/entities/-/entities-8.1.0.tgz",
+            "integrity": "sha512-kxL7msIffSuh9aaFAMD7rxAIuTRMAHMeBtgHW2yUdWw732ZNh4MehkF2gdjvtdmikkaIP9bFDDJOPlsvm7avrA==",
             "dev": true,
             "license": "BSD-2-Clause",
             "engines": {
@@ -3957,22 +3890,23 @@
             }
         },
         "node_modules/es-module-lexer": {
-            "version": "2.3.1",
-            "resolved": "https://registry.npmjs.org/es-module-lexer/-/es-module-lexer-2.3.1.tgz",
-            "integrity": "sha512-shc1dbU90Yl/xq1QrC7QRtfcwURZuVRfPhZbDoldJ1cn1gzDvBaBWlv0eFolj5+0znnPJz5TXLxsN77X/12KTA==",
+            "version": "2.3.2",
+            "resolved": "https://registry.npmjs.org/es-module-lexer/-/es-module-lexer-2.3.2.tgz",
+            "integrity": "sha512-poHGpORABojJJucnV9KbOavETW8lBVnphkW77ER5/BQ5Fz7oXSoCNek7IH3vR5nRjdsEz926ibFYX8KtLQmdyw==",
             "dev": true,
             "license": "MIT"
         },
         "node_modules/es-toolkit": {
-            "version": "1.50.0",
-            "resolved": "https://registry.npmjs.org/es-toolkit/-/es-toolkit-1.50.0.tgz",
-            "integrity": "sha512-OyZKhUVvEep9ITEiwHn8GKnMRQIVqoSIX7WnRbkWgJkllCujilqP2rD0u979tkl8wqyc8ICwlc1UBVv/Sl1G6w==",
+            "version": "1.52.0",
+            "resolved": "https://registry.npmjs.org/es-toolkit/-/es-toolkit-1.52.0.tgz",
+            "integrity": "sha512-XTNEJQh1tY1ZJVcf6ayP/2n4ZPyaHlW2FWs7xvw5ddPuhUVjLD3olQVQS7kf58JbAB48iL0uL/jerTrjtV3lDA==",
             "dev": true,
             "license": "MIT",
             "workspaces": [
                 "docs",
                 "benchmarks",
-                "tests/types"
+                "tests/types",
+                "tests/browser-compat"
             ]
         },
         "node_modules/es6-promise": {
@@ -4026,9 +3960,9 @@
             }
         },
         "node_modules/exsolve": {
-            "version": "1.1.1",
-            "resolved": "https://registry.npmjs.org/exsolve/-/exsolve-1.1.1.tgz",
-            "integrity": "sha512-9U/jZUgjnSGyntRr6y5Muu1MJcwFl6kPu7k8qLF0IMNfLqvw0NZ4nnVDq0RVoZ0RvCyumib4Ez3KYrVfilrw+g==",
+            "version": "1.1.3",
+            "resolved": "https://registry.npmjs.org/exsolve/-/exsolve-1.1.3.tgz",
+            "integrity": "sha512-kuzL9zherLQoqDeQaS55AiiIg1kb4KYXaSusTtgZTPlvKP2gGCI82LNmBNh5RjDVUXIcmgx+/Mx7vPwRzBbhJA==",
             "dev": true,
             "license": "MIT"
         },
@@ -4047,9 +3981,9 @@
             "license": "MIT"
         },
         "node_modules/fast-uri": {
-            "version": "3.1.5",
-            "resolved": "https://registry.npmjs.org/fast-uri/-/fast-uri-3.1.5.tgz",
-            "integrity": "sha512-gHwA1O9LDIcKunMKhObS/HimwtehO1nPUECKAu5TpKgaO19fcWEl4bliWe1jWxVFvIXztJjjQ4L8XQ1EU9f7Jw==",
+            "version": "3.1.8",
+            "resolved": "https://registry.npmjs.org/fast-uri/-/fast-uri-3.1.8.tgz",
+            "integrity": "sha512-GZMtZUTNRpOVIECoXwLNZS5xUGE+mVNbTB8h/7Rwh2TFWcBQiPzTgyZi05BF9UMZKkLJv8XBRJTlU7zg8+ZfMg==",
             "devOptional": true,
             "funding": [
                 {
@@ -4096,13 +4030,13 @@
             }
         },
         "node_modules/framer-motion": {
-            "version": "13.1.0",
-            "resolved": "https://registry.npmjs.org/framer-motion/-/framer-motion-13.1.0.tgz",
-            "integrity": "sha512-QSZrF0Id3QGuHJ+OL+9PSY9pk86C8ERFalwAGSchzTm65+ZoGH/RM26lmEARLljcHj2lqhv0jZOOks+EI3COOw==",
+            "version": "13.5.1",
+            "resolved": "https://registry.npmjs.org/framer-motion/-/framer-motion-13.5.1.tgz",
+            "integrity": "sha512-HeWOaeHD3kyTSIEMT6+nw7fBn4saIfxxabZyAITbycAl4xr1kzGJKIvGt/OWghSlvIA9qTnZ1zTGelHAe6S8DA==",
             "license": "MIT",
             "dependencies": {
-                "motion-dom": "^13.0.0",
-                "motion-utils": "^13.0.0",
+                "motion-dom": "13.5.1",
+                "motion-utils": "13.5.0",
                 "tslib": "^2.4.0"
             },
             "peerDependencies": {
@@ -4119,9 +4053,9 @@
             }
         },
         "node_modules/fsevents": {
-            "version": "2.3.2",
-            "resolved": "https://registry.npmjs.org/fsevents/-/fsevents-2.3.2.tgz",
-            "integrity": "sha512-xiqMQR4xAeHTuB9uWm+fFRcIOgKBMiOBP+eXiyT7jsgVCq1bkVygt00oASowB7EdtpOHaaPgKt812P9ab+DDKA==",
+            "version": "2.3.3",
+            "resolved": "https://registry.npmjs.org/fsevents/-/fsevents-2.3.3.tgz",
+            "integrity": "sha512-5xoDfX+fL7faATnagmWPpbFtwh/R77WmMMqqHGS65C3vvB0YHrgF+B1YmZ3441tMj5n63k0212XNoJwzlhffQw==",
             "dev": true,
             "hasInstallScript": true,
             "license": "MIT",
@@ -4169,16 +4103,16 @@
             "license": "ISC"
         },
         "node_modules/html-encoding-sniffer": {
-            "version": "6.0.0",
-            "resolved": "https://registry.npmjs.org/html-encoding-sniffer/-/html-encoding-sniffer-6.0.0.tgz",
-            "integrity": "sha512-CV9TW3Y3f8/wT0BRFc1/KAVQ3TUHiXmaAb6VW9vtiMFf7SLoMd1PdAc4W3KFOFETBJUb90KatHqlsZMWV+R9Gg==",
+            "version": "7.0.0",
+            "resolved": "https://registry.npmjs.org/html-encoding-sniffer/-/html-encoding-sniffer-7.0.0.tgz",
+            "integrity": "sha512-UikN5yr7xsCDAq87Or5or0PAlD3HJJOKVzM05az588WnpDJ4Ux7a2A53Qi6gofGg2/EtvF/H4hCi/TXfCW4Y6w==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@exodus/bytes": "^1.6.0"
+                "@exodus/bytes": "^1.15.1"
             },
             "engines": {
-                "node": "^20.19.0 || ^22.12.0 || >=24.0.0"
+                "node": "^22.13.0 || >=24.0.0"
             }
         },
         "node_modules/html-parse-stringify": {
@@ -4198,9 +4132,9 @@
             "license": "MIT"
         },
         "node_modules/i18next": {
-            "version": "26.3.6",
-            "resolved": "https://registry.npmjs.org/i18next/-/i18next-26.3.6.tgz",
-            "integrity": "sha512-Bu5Z2nAXgfVyM8xvW3jk9EKRIuX37PudsrBViThNFx7CR7aaYTpP01cxNB/E4c4UUzTDiAZRstEhsRfPOL/8xA==",
+            "version": "26.4.5",
+            "resolved": "https://registry.npmjs.org/i18next/-/i18next-26.4.5.tgz",
+            "integrity": "sha512-CY9xqbWNQ+eLGDhFX3eNl1kDO1amJixszVKjC4Nd0tvfxUFLKqarN0VUHRt+2b88U7bkNIhnL84dRKQ5mFI+fg==",
             "funding": [
                 {
                     "type": "individual",
@@ -4267,27 +4201,19 @@
             }
         },
         "node_modules/jotai": {
-            "version": "2.20.2",
-            "resolved": "https://registry.npmjs.org/jotai/-/jotai-2.20.2.tgz",
-            "integrity": "sha512-aHB4CNb9qRcyf0mwSB6EO5bCGAjx8cTwFgOFCE2leOnTzqACbnSWG8XoWB3LxCT1Qoj03I1OWAHszDmN4uHb/w==",
+            "version": "3.0.1",
+            "resolved": "https://registry.npmjs.org/jotai/-/jotai-3.0.1.tgz",
+            "integrity": "sha512-6tS7wY9otdiNp26Wqb/1ds3OuVJVoV+tJlN4hpLrYmfFf/t9bauVt+zKBNSpS5qSl5h6GieVQ+OknVraZX+udQ==",
             "license": "MIT",
             "peer": true,
             "engines": {
-                "node": ">=12.20.0"
+                "node": ">=22.12.0"
             },
             "peerDependencies": {
-                "@babel/core": ">=7.0.0",
-                "@babel/template": ">=7.0.0",
-                "@types/react": ">=17.0.0",
-                "react": ">=17.0.0"
+                "@types/react": ">=18.0.0",
+                "react": ">=18.0.0"
             },
             "peerDependenciesMeta": {
-                "@babel/core": {
-                    "optional": true
-                },
-                "@babel/template": {
-                    "optional": true
-                },
                 "@types/react": {
                     "optional": true
                 },
@@ -4312,9 +4238,9 @@
             "license": "MIT"
         },
         "node_modules/js-yaml": {
-            "version": "4.3.1",
-            "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-4.3.1.tgz",
-            "integrity": "sha512-CY6crGq313MX8GkwvB7tzgp99vjQxY1++5y10/BKN/GUfHqWaOGQMNZkBvqSzsZKWk/ijwHlWzzkLulsGHhjWQ==",
+            "version": "4.3.2",
+            "resolved": "https://registry.npmjs.org/js-yaml/-/js-yaml-4.3.2.tgz",
+            "integrity": "sha512-SFNOvSJ+Dgf/9An904Yx+CgSlIPCkIpao4qo51lpee25TIRejdH3rhR4EZMGoNx3/TP3O+wzWuiTFl4sqbltzA==",
             "dev": true,
             "funding": [
                 {
@@ -4335,32 +4261,31 @@
             }
         },
         "node_modules/jsdom": {
-            "version": "30.0.1",
-            "resolved": "https://registry.npmjs.org/jsdom/-/jsdom-30.0.1.tgz",
-            "integrity": "sha512-52v7mUVUfNQVYYqE1lcdaymWL0njO7lTLUog6ZvW2U5KsbiLk/GnZlVJ+qx0xfNJZ6Gn+KSpPNE52vurbxZwrA==",
+            "version": "30.1.2",
+            "resolved": "https://registry.npmjs.org/jsdom/-/jsdom-30.1.2.tgz",
+            "integrity": "sha512-0FFE/jE1rppmVfUrJUgxqXjcwolZYIGtAgj1pTussMhNZxIxi7W/PvfWaMNroGi2B36X1IKHbexpZ9DhkoOPiQ==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@asamuzakjp/css-color": "^6.0.5",
-                "@asamuzakjp/dom-selector": "^8.3.0",
+                "@asamuzakjp/css-color": "^7.1.3",
+                "@asamuzakjp/dom-selector": "^9.2.4",
                 "@bramus/specificity": "^2.4.2",
-                "@csstools/css-syntax-patches-for-csstree": "^1.1.7",
-                "@exodus/bytes": "^1.15.1",
+                "@csstools/css-syntax-patches-for-csstree": "^1.1.15",
+                "@exodus/bytes": "^1.16.0",
                 "css-tree": "^3.2.1",
-                "data-urls": "^7.0.0",
+                "data-urls": "^8.0.0",
                 "decimal.js": "^10.6.0",
-                "html-encoding-sniffer": "^6.0.0",
+                "html-encoding-sniffer": "^7.0.0",
                 "is-potential-custom-element-name": "^1.0.1",
-                "lru-cache": "^11.5.2",
+                "lru-cache": "^11.5.3",
                 "parse5": "^8.0.1",
                 "saxes": "^6.0.0",
-                "symbol-tree": "^3.2.4",
                 "tough-cookie": "^6.0.2",
-                "undici": "^8.9.0",
-                "w3c-xmlserializer": "^5.0.0",
+                "undici": "^8.11.2",
+                "w3c-xmlserializer": "^6.0.0",
                 "webidl-conversions": "^8.0.1",
                 "whatwg-mimetype": "^5.0.0",
-                "whatwg-url": "^17.1.0",
+                "whatwg-url": "^17.2.0",
                 "xml-name-validator": "^5.0.0"
             },
             "engines": {
@@ -4662,9 +4587,9 @@
             "license": "MIT"
         },
         "node_modules/lru-cache": {
-            "version": "11.5.2",
-            "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-11.5.2.tgz",
-            "integrity": "sha512-4pfM1Ff0x50o0tQwb5ucw/RzNyD0/YJME6IVcStalZuMWxdt3sR3huStTtxz4PUmvZfRguvDejasvQ2kifR11g==",
+            "version": "11.5.3",
+            "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-11.5.3.tgz",
+            "integrity": "sha512-U4N8FgzmWxc8k1VH8Kr6lQg18U7Fjvby6wXHVRX/ZZ7IwWbRMgrRbP0Wrb5q5NVinryp4SQampHKdvtecItxUg==",
             "dev": true,
             "license": "BlueOak-1.0.0",
             "engines": {
@@ -4672,12 +4597,18 @@
             }
         },
         "node_modules/lucide-react": {
-            "version": "1.31.0",
-            "resolved": "https://registry.npmjs.org/lucide-react/-/lucide-react-1.31.0.tgz",
-            "integrity": "sha512-G8u2eEtoHUnUa9f8lbvqDhCiORMnYLdUEo06EEG9MQvHQrInKcX3Pa2TH39MM5qyzRcWETxB0+aOwAPI1g1kEg==",
+            "version": "1.57.0",
+            "resolved": "https://registry.npmjs.org/lucide-react/-/lucide-react-1.57.0.tgz",
+            "integrity": "sha512-bXFZEucYhAzLD62Jse76AbTR6LiSLTn3Tqir2f1n8rZrWAdLodYy7jnRZSPIT89dRLk/IseMOUWG82wJtTyTTw==",
             "license": "ISC",
             "peerDependencies": {
+                "@types/react": "*",
                 "react": "^16.5.1 || ^17.0.0 || ^18.0.0 || ^19.0.0"
+            },
+            "peerDependenciesMeta": {
+                "@types/react": {
+                    "optional": true
+                }
             }
         },
         "node_modules/luxon": {
@@ -4731,18 +4662,18 @@
             }
         },
         "node_modules/motion-dom": {
-            "version": "13.0.0",
-            "resolved": "https://registry.npmjs.org/motion-dom/-/motion-dom-13.0.0.tgz",
-            "integrity": "sha512-Xk+SJas70uMAUIApg+m3lZDShxI3LBFHq7mFGbBKoRXc2PVPDyAKmzN64Bbzt4CZdP/CItTiJxWtn4TA0v53Ng==",
+            "version": "13.5.1",
+            "resolved": "https://registry.npmjs.org/motion-dom/-/motion-dom-13.5.1.tgz",
+            "integrity": "sha512-/7CVCD20Mz1KobktorpdgvowV0V41J7UxqE+qWS3GkSJqrRr5ft+2RloOYtEKv+wvBp3JaSFBclhxt4ja8ovHg==",
             "license": "MIT",
             "dependencies": {
-                "motion-utils": "^13.0.0"
+                "motion-utils": "13.5.0"
             }
         },
         "node_modules/motion-utils": {
-            "version": "13.0.0",
-            "resolved": "https://registry.npmjs.org/motion-utils/-/motion-utils-13.0.0.tgz",
-            "integrity": "sha512-7DnN7TmbLcYXcG4RVadXIihWlyuM9afoUww8Y5Agg431kGKiuL2/OMyP4mJ5wLz+pvN3t5ySClLOaVXJ+wekRQ==",
+            "version": "13.5.0",
+            "resolved": "https://registry.npmjs.org/motion-utils/-/motion-utils-13.5.0.tgz",
+            "integrity": "sha512-Hqe/sqjIKliPZg8sVjWAkdySDPJNIeKH+euVkDOG8ri3DUUU7ZjndmHsGqEPz2iHpiyVaV5I22iguCMHU2he+Q==",
             "license": "MIT"
         },
         "node_modules/ms": {
@@ -4752,9 +4683,9 @@
             "license": "MIT"
         },
         "node_modules/nanoid": {
-            "version": "3.3.18",
-            "resolved": "https://registry.npmjs.org/nanoid/-/nanoid-3.3.18.tgz",
-            "integrity": "sha512-DTg4MJbGMWkfi6VZFdNt2/caMbQy4Ou+Op/hJQvGEWcnVfoA1QA+xzRKAzw9jD6+GVOOeYr/mIcuDSdug6F6+w==",
+            "version": "3.3.20",
+            "resolved": "https://registry.npmjs.org/nanoid/-/nanoid-3.3.20.tgz",
+            "integrity": "sha512-uKdg2G3GNCKQn9byYOpxbGqrT2fGO5KRt5J/8b3pok8rT6qxGWF6hxMyJiEYtAf+FVyYuD9hRaDqX5uPFYJ4ZQ==",
             "funding": [
                 {
                     "type": "github",
@@ -4849,9 +4780,9 @@
             }
         },
         "node_modules/node-releases": {
-            "version": "2.0.53",
-            "resolved": "https://registry.npmjs.org/node-releases/-/node-releases-2.0.53.tgz",
-            "integrity": "sha512-D9UOmYG3UH1V+ENW56t5QXBwJw1YEY18ruVeus89Rw+SyIgjPkCO84bRzO3uNIYosJbNwiabWVn48o3uJLjxFQ==",
+            "version": "2.0.58",
+            "resolved": "https://registry.npmjs.org/node-releases/-/node-releases-2.0.58.tgz",
+            "integrity": "sha512-BdiKAgbfRlvfMq/XzO/AF9NPmaA8a+YpLAyAFTVFBj3gARrAIfWvNq7Q7NE4se3KgFu0KkrvQMxTS0XVnsGzHg==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -4964,9 +4895,9 @@
             }
         },
         "node_modules/obug": {
-            "version": "2.1.4",
-            "resolved": "https://registry.npmjs.org/obug/-/obug-2.1.4.tgz",
-            "integrity": "sha512-4a+OsYv9UktOJKE+l1A4OufDgdRF9PifWj+tJnHURo/P+WOxpG4GzUFL9qCalmWauao6ogiG+QvnCovwPoyAWA==",
+            "version": "3.0.0",
+            "resolved": "https://registry.npmjs.org/obug/-/obug-3.0.0.tgz",
+            "integrity": "sha512-5vvB5+W7ePv+p3uqxi+RcW1XAzLW0/hxt3/4X4Lc4qHudzOhmBiBwOY6DRob4WnanAEGvNcLjF+KNOufrUoEQw==",
             "dev": true,
             "funding": [
                 "https://github.com/sponsors/sxzz",
@@ -4992,9 +4923,9 @@
             "license": "MIT"
         },
         "node_modules/oxlint": {
-            "version": "1.78.0",
-            "resolved": "https://registry.npmjs.org/oxlint/-/oxlint-1.78.0.tgz",
-            "integrity": "sha512-QgQePuxIqKOzo1KSjG2EnITEeWvWnKAm77eq8nrMtf6AGoA+zyGc4PFYtDNJSD25g/ibOwfQ851hZ4/SPkMVoA==",
+            "version": "1.86.0",
+            "resolved": "https://registry.npmjs.org/oxlint/-/oxlint-1.86.0.tgz",
+            "integrity": "sha512-og0lhgvZfgGF//gOOmZXvtr+GmBbAGEnbEhv/QUg7UW2Wi4wHMnJbnMD+zuHgPdJxdklfgpPupdlAaAySyxrZg==",
             "dev": true,
             "license": "MIT",
             "bin": {
@@ -5004,31 +4935,31 @@
                 "node": "^20.19.0 || >=22.12.0"
             },
             "funding": {
-                "url": "https://github.com/sponsors/Boshen"
+                "url": "https://github.com/sponsors/oxc-project"
             },
             "optionalDependencies": {
-                "@oxlint/binding-android-arm-eabi": "1.78.0",
-                "@oxlint/binding-android-arm64": "1.78.0",
-                "@oxlint/binding-darwin-arm64": "1.78.0",
-                "@oxlint/binding-darwin-x64": "1.78.0",
-                "@oxlint/binding-freebsd-x64": "1.78.0",
-                "@oxlint/binding-linux-arm-gnueabihf": "1.78.0",
-                "@oxlint/binding-linux-arm-musleabihf": "1.78.0",
-                "@oxlint/binding-linux-arm64-gnu": "1.78.0",
-                "@oxlint/binding-linux-arm64-musl": "1.78.0",
-                "@oxlint/binding-linux-ppc64-gnu": "1.78.0",
-                "@oxlint/binding-linux-riscv64-gnu": "1.78.0",
-                "@oxlint/binding-linux-riscv64-musl": "1.78.0",
-                "@oxlint/binding-linux-s390x-gnu": "1.78.0",
-                "@oxlint/binding-linux-x64-gnu": "1.78.0",
-                "@oxlint/binding-linux-x64-musl": "1.78.0",
-                "@oxlint/binding-openharmony-arm64": "1.78.0",
-                "@oxlint/binding-win32-arm64-msvc": "1.78.0",
-                "@oxlint/binding-win32-ia32-msvc": "1.78.0",
-                "@oxlint/binding-win32-x64-msvc": "1.78.0"
+                "@oxlint/binding-android-arm-eabi": "1.86.0",
+                "@oxlint/binding-android-arm64": "1.86.0",
+                "@oxlint/binding-darwin-arm64": "1.86.0",
+                "@oxlint/binding-darwin-x64": "1.86.0",
+                "@oxlint/binding-freebsd-x64": "1.86.0",
+                "@oxlint/binding-linux-arm-gnueabihf": "1.86.0",
+                "@oxlint/binding-linux-arm-musleabihf": "1.86.0",
+                "@oxlint/binding-linux-arm64-gnu": "1.86.0",
+                "@oxlint/binding-linux-arm64-musl": "1.86.0",
+                "@oxlint/binding-linux-ppc64-gnu": "1.86.0",
+                "@oxlint/binding-linux-riscv64-gnu": "1.86.0",
+                "@oxlint/binding-linux-riscv64-musl": "1.86.0",
+                "@oxlint/binding-linux-s390x-gnu": "1.86.0",
+                "@oxlint/binding-linux-x64-gnu": "1.86.0",
+                "@oxlint/binding-linux-x64-musl": "1.86.0",
+                "@oxlint/binding-openharmony-arm64": "1.86.0",
+                "@oxlint/binding-win32-arm64-msvc": "1.86.0",
+                "@oxlint/binding-win32-ia32-msvc": "1.86.0",
+                "@oxlint/binding-win32-x64-msvc": "1.86.0"
             },
             "peerDependencies": {
-                "oxlint-tsgolint": ">=7.0.2001",
+                "oxlint-tsgolint": ">=7.0.2003",
                 "vite-plus": "*"
             },
             "peerDependenciesMeta": {
@@ -5089,9 +5020,9 @@
             "license": "ISC"
         },
         "node_modules/picomatch": {
-            "version": "4.0.5",
-            "resolved": "https://registry.npmjs.org/picomatch/-/picomatch-4.0.5.tgz",
-            "integrity": "sha512-RvwwcruNjI1ncT5xRakeyS9Lf8lcItv34KD+aif+VH9kduAyfYBipGh12274xtenIPZ119/R9BdTBa8gAwSh0A==",
+            "version": "4.0.7",
+            "resolved": "https://registry.npmjs.org/picomatch/-/picomatch-4.0.7.tgz",
+            "integrity": "sha512-qcJu88Q2IWqJsDD529JKMdwGm/dvInW4HvQnRwiH9JtihJvzGOscDtHE3x1pBKeUOTysQ8kVmLnJ2kJu7yhcGA==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -5102,40 +5033,44 @@
             }
         },
         "node_modules/pkg-types": {
-            "version": "2.3.1",
-            "resolved": "https://registry.npmjs.org/pkg-types/-/pkg-types-2.3.1.tgz",
-            "integrity": "sha512-y+ichcgc2LrADuhLNAx8DFjVfgz91pRxfZdI3UDhxHvcVEZsenLO+7XaU5vOp0u/7V/wZ+plyuQxtrDlZJ+yeg==",
+            "version": "2.3.3",
+            "resolved": "https://registry.npmjs.org/pkg-types/-/pkg-types-2.3.3.tgz",
+            "integrity": "sha512-j/lCFdcppV0JxWpCEITdbDltBxPP6cHT+yNJ6Go2OgoSA9518X847X9z0p6LtA4Nc16+eQzCZjRrWanTGvHJ5w==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "confbox": "^0.2.4",
-                "exsolve": "^1.0.8",
+                "confbox": "^0.3.1",
+                "exsolve": "^1.1.1",
                 "pathe": "^2.0.3"
             }
         },
+        "node_modules/pkg-types/node_modules/confbox": {
+            "version": "0.3.1",
+            "resolved": "https://registry.npmjs.org/confbox/-/confbox-0.3.1.tgz",
+            "integrity": "sha512-cKUSoKa8YxFZZSmraVi7onONx3amu77ngK3kGpsYHDH7drPwCRkQE1RYMPlLRrMtnciRj274XNRxcHxnKmDSnA==",
+            "dev": true,
+            "license": "MIT"
+        },
         "node_modules/playwright": {
-            "version": "1.62.1",
-            "resolved": "https://registry.npmjs.org/playwright/-/playwright-1.62.1.tgz",
-            "integrity": "sha512-0M+L3LAD8/nm554LOla9Ayx0j0tmFZ0FBcoQ7F1VuVHpM/XpiC8RcDzBQB8W5+hA8L22THxELzeF+2WcUzvcLg==",
+            "version": "1.64.1",
+            "resolved": "https://registry.npmjs.org/playwright/-/playwright-1.64.1.tgz",
+            "integrity": "sha512-HCrVhHr5QQuwYoswEUGTb7gGp522yflbv/ST8nF4sFWGuLjQCt17Q/EubpGGSNKYn1tsTCPZxqHhHCfVURu7UA==",
             "dev": true,
             "license": "Apache-2.0",
             "dependencies": {
-                "playwright-core": "1.62.1"
+                "playwright-core": "1.64.1"
             },
             "bin": {
                 "playwright": "cli.js"
             },
             "engines": {
                 "node": ">=20"
-            },
-            "optionalDependencies": {
-                "fsevents": "2.3.2"
             }
         },
         "node_modules/playwright-core": {
-            "version": "1.62.1",
-            "resolved": "https://registry.npmjs.org/playwright-core/-/playwright-core-1.62.1.tgz",
-            "integrity": "sha512-wPYSwEBJY9GHraISXqyqtx0na0LpO3XEX7jNDhntbex7tzUS7kLnZsOlFruFJB4Hi/rhDMjXGqHewDZ68nYZVw==",
+            "version": "1.64.1",
+            "resolved": "https://registry.npmjs.org/playwright-core/-/playwright-core-1.64.1.tgz",
+            "integrity": "sha512-BC4s8y6SEVA6Q1rSxZTto8hI1KUI3xXlHGZgvGqP4IqPdI/a6FX9H29IDNz7vKo9l21b6LfYosScPL6M3xxyDQ==",
             "dev": true,
             "license": "Apache-2.0",
             "bin": {
@@ -5146,9 +5081,9 @@
             }
         },
         "node_modules/postcss": {
-            "version": "8.5.26",
-            "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.26.tgz",
-            "integrity": "sha512-u82N74LFzG8ca+dD8puPnplTXoGH4fTPpVGuIbt36G3qvNlkvfD0lEAZSxaly3KX8TS/L1A1gsCEmvKmBcVbkQ==",
+            "version": "8.5.28",
+            "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.28.tgz",
+            "integrity": "sha512-RRuzqDtt5Y9h3quz5hWhK+TPnsmVs6WwSU6LkJMeY4HstUEDuYTG8UJSdawMRzmzAtV+KEoG8N3Qg2qLy5vM/A==",
             "funding": [
                 {
                     "type": "opencollective",
@@ -5165,7 +5100,7 @@
             ],
             "license": "MIT",
             "dependencies": {
-                "nanoid": "^3.3.17",
+                "nanoid": "^3.3.18",
                 "picocolors": "^1.1.1",
                 "source-map-js": "^1.2.1"
             },
@@ -5181,9 +5116,9 @@
             "license": "MIT"
         },
         "node_modules/prettier": {
-            "version": "3.9.6",
-            "resolved": "https://registry.npmjs.org/prettier/-/prettier-3.9.6.tgz",
-            "integrity": "sha512-OpN0zzVdiaiAhxpuuj5efpIS4sY9j7bY6uR5mnj5yPzGkdkjNKSJeUThPb60Jw29QuAZgA4o+/iB49kFiaBX6g==",
+            "version": "3.9.10",
+            "resolved": "https://registry.npmjs.org/prettier/-/prettier-3.9.10.tgz",
+            "integrity": "sha512-skGHTH1Yb9QvaTC4hWnRTzEYtCpApF0UMBPz+t/0ZPzP8ihefo/btKd+QA7pUE0fEwA1SbS/NmhyEcstdXOIdA==",
             "license": "MIT",
             "peer": true,
             "bin": {
@@ -5300,29 +5235,29 @@
             }
         },
         "node_modules/rc9": {
-            "version": "3.0.1",
-            "resolved": "https://registry.npmjs.org/rc9/-/rc9-3.0.1.tgz",
-            "integrity": "sha512-gMDyleLWVE+i6Sgtc0QbbY6pEKqYs97NGi6isHQPqYlLemPoO8dxQ3uGi0f4NiP98c+jMW6cG1Kx9dDwfvqARQ==",
+            "version": "3.1.0",
+            "resolved": "https://registry.npmjs.org/rc9/-/rc9-3.1.0.tgz",
+            "integrity": "sha512-ufjkNVzbRHKcCOmTahZkmVsyc3W+MSk3jY03m+a7tGHkIsdVMG9l10/3HvFbWkkKzY5VFp3pkRsIo/UYgmFL7Q==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "defu": "^6.1.6",
+                "defu": "^6.1.7",
                 "destr": "^2.0.5"
             }
         },
         "node_modules/react": {
-            "version": "19.2.8",
-            "resolved": "https://registry.npmjs.org/react/-/react-19.2.8.tgz",
-            "integrity": "sha512-PWaYA1L/q9u2u7xYQi+Y3L3Yfnie7XyLeaJICV1MGD6LprsBxcAqGjYyr0eY3p+QdsA+x/Irkt4Qif8D63+Sbw==",
+            "version": "19.3.1",
+            "resolved": "https://registry.npmjs.org/react/-/react-19.3.1.tgz",
+            "integrity": "sha512-QNhWdt7nrgVWWQG58QuGsAR3jv3Hbe4mb4vz7w2csnHavciZJgda1CPNaldF6eVxv90ud3jUXpKlHL69gO38yw==",
             "license": "MIT",
             "engines": {
                 "node": ">=0.10.0"
             }
         },
         "node_modules/react-day-picker": {
-            "version": "10.0.1",
-            "resolved": "https://registry.npmjs.org/react-day-picker/-/react-day-picker-10.0.1.tgz",
-            "integrity": "sha512-eNh6BlwcYInWaJtRv18mXQ06Ys/H6rdTZAnTaSdOYJuTpwP1JMCHNd1FDRadA+gbeinq+psdULN5Xnowy9mV8w==",
+            "version": "10.0.2",
+            "resolved": "https://registry.npmjs.org/react-day-picker/-/react-day-picker-10.0.2.tgz",
+            "integrity": "sha512-QetiKtZWE9Uaw/pM/SYNv6WPYOTRnSJ2puL0GgwkmUFMIwiY0dtjH1W4B7DOVXVNQM0ZOClGpH/heOfBSzWeiA==",
             "license": "MIT",
             "dependencies": {
                 "@date-fns/tz": "^1.4.1",
@@ -5346,21 +5281,21 @@
             }
         },
         "node_modules/react-dom": {
-            "version": "19.2.8",
-            "resolved": "https://registry.npmjs.org/react-dom/-/react-dom-19.2.8.tgz",
-            "integrity": "sha512-rVprimfGBG3DR+Tq0IQG2DT5PxKth1WIGDmj5yPmlzr4YBe7uyE+Du4oVqTDXZSHGGGXRtTJEGSSePyQCMBglQ==",
+            "version": "19.3.1",
+            "resolved": "https://registry.npmjs.org/react-dom/-/react-dom-19.3.1.tgz",
+            "integrity": "sha512-Y0bARz53lhEC1NMCASs0/j+faB/zqt3R8hpvg1e8+61ZVJ4UL0UdC4cBbXfZMcIuhrfgeILTLe+ZeBCavQPtKQ==",
             "license": "MIT",
             "dependencies": {
-                "scheduler": "^0.27.0"
+                "scheduler": "^0.28.0"
             },
             "peerDependencies": {
-                "react": "^19.2.8"
+                "react": "^19.3.1"
             }
         },
         "node_modules/react-hook-form": {
-            "version": "7.85.0",
-            "resolved": "https://registry.npmjs.org/react-hook-form/-/react-hook-form-7.85.0.tgz",
-            "integrity": "sha512-U2MTriFXnclmV4rOE20p2DcRFv5WEg3FIcBFOKcOLFHDVvGIMPvLTkTWefUsonmlaVy23khVDxDWym6uJVGOzw==",
+            "version": "7.90.0",
+            "resolved": "https://registry.npmjs.org/react-hook-form/-/react-hook-form-7.90.0.tgz",
+            "integrity": "sha512-+NdG0FLzCPhFOp2NNxaUYLF9fyZhNjx9FTBBSYWF71/l6BBlmIc/j6xlp3DbaHWLJbIG7Zd8oznA19xJClU97w==",
             "license": "MIT",
             "engines": {
                 "node": ">=18.0.0"
@@ -5370,16 +5305,22 @@
                 "url": "https://opencollective.com/react-hook-form"
             },
             "peerDependencies": {
+                "@types/react": "*",
                 "react": "^16.8.0 || ^17 || ^18 || ^19"
+            },
+            "peerDependenciesMeta": {
+                "@types/react": {
+                    "optional": true
+                }
             }
         },
         "node_modules/react-i18next": {
-            "version": "17.0.11",
-            "resolved": "https://registry.npmjs.org/react-i18next/-/react-i18next-17.0.11.tgz",
-            "integrity": "sha512-cDtkXgxjuFTWUH6V+aQn1Ve5vDiUztCNPWW5GtSHDccsgRXO1nE6QFWCEmc1KAutrb3OUv87wFShJL5RhUwPXg==",
+            "version": "17.0.16",
+            "resolved": "https://registry.npmjs.org/react-i18next/-/react-i18next-17.0.16.tgz",
+            "integrity": "sha512-7uImVD9hG5yUOaP5KHVied1x0A004Di/KU031ULR35Ma+9e9H5GdnNZHgQEIByyAz+IAXBkRDTedNVzjPUH8ZA==",
             "license": "MIT",
             "dependencies": {
-                "@babel/runtime": "^7.29.2",
+                "@babel/runtime": "^7.29.7",
                 "html-parse-stringify": "^4.0.1",
                 "use-sync-external-store": "^1.6.0"
             },
@@ -5455,9 +5396,9 @@
             }
         },
         "node_modules/react-router": {
-            "version": "7.18.2",
-            "resolved": "https://registry.npmjs.org/react-router/-/react-router-7.18.2.tgz",
-            "integrity": "sha512-aUVMjFm3GAPTTZL7oYr5E7ETiqfQCHRLH+B+5afnICvf0r7kkK4eR6SMuwbSTJw/7t+12khT/Kahij49fqOCIg==",
+            "version": "7.18.4",
+            "resolved": "https://registry.npmjs.org/react-router/-/react-router-7.18.4.tgz",
+            "integrity": "sha512-PUPQcMhMGRAslLcvtlPz/kmzBEWPhLdgLFrL7pLNepBL6dX0lWj4WD2cUYVgYCuT3jxvghYFg81cDTj44DhetQ==",
             "license": "MIT",
             "dependencies": {
                 "cookie": "^1.0.1",
@@ -5477,12 +5418,12 @@
             }
         },
         "node_modules/react-router-dom": {
-            "version": "7.18.2",
-            "resolved": "https://registry.npmjs.org/react-router-dom/-/react-router-dom-7.18.2.tgz",
-            "integrity": "sha512-AIKJ/jgGlFb3EbfCXk5Gzshiwt+l3mqbCrNjmEWMMjqQxNJ3svBa6bgzFyCC2Sw3RA0VWF1kg3uQf2OFhxb8hw==",
+            "version": "7.18.4",
+            "resolved": "https://registry.npmjs.org/react-router-dom/-/react-router-dom-7.18.4.tgz",
+            "integrity": "sha512-yrfmJHIpDG7taCpqKjT1G5B6q3O2K+RN8/fgNf0lTjCwiPbQ0ei6vXX9ZjQR+7ld8Tr7Z5xmyMnZ8YJrphWQUw==",
             "license": "MIT",
             "dependencies": {
-                "react-router": "7.18.2"
+                "react-router": "7.18.4"
             },
             "engines": {
                 "node": ">=20.0.0"
@@ -5515,9 +5456,9 @@
             }
         },
         "node_modules/react-virtuoso": {
-            "version": "4.18.11",
-            "resolved": "https://registry.npmjs.org/react-virtuoso/-/react-virtuoso-4.18.11.tgz",
-            "integrity": "sha512-Qeeq9vqa5seCxACvzbQTUeq3s2/Bu+VlwOMF0jfy3E/ZKHLiXWwJpXBhv2rckqYkvm1XRVFLCBMCmqCU8JNEJg==",
+            "version": "4.18.19",
+            "resolved": "https://registry.npmjs.org/react-virtuoso/-/react-virtuoso-4.18.19.tgz",
+            "integrity": "sha512-dewyZisA5IiQTldh7eHM5KpI+qxi0nKRVYi2iM01XmPkNa5tjvVUKJKAIc6ted1hAK1/NFlXuhXpVYqGHHdcdQ==",
             "license": "MIT",
             "peerDependencies": {
                 "react": ">=16 || >=17 || >= 18 || >= 19",
@@ -5569,13 +5510,13 @@
             }
         },
         "node_modules/rolldown": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/rolldown/-/rolldown-1.2.4.tgz",
-            "integrity": "sha512-rSr7irW0K7QRWzjdJXqZowkcRdDtjRduh43rBltnVKd0VFq839l1lJoDvGJb6gl7+4rTTCrPWu+YfujUL8Ug7w==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/rolldown/-/rolldown-1.2.14.tgz",
+            "integrity": "sha512-eTBTTqMR6uHKLgcUqpJP8ntzDI6V4LYA8negAMBEI7gkgVvOdrx6VsvS2Ym+83KhOPdLCHWJu0w7UQFJZhHKNw==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@oxc-project/types": "=0.144.0",
+                "@oxc-project/types": "=0.154.0",
                 "@rolldown/pluginutils": "^1.0.0"
             },
             "bin": {
@@ -5585,20 +5526,21 @@
                 "node": "^20.19.0 || >=22.12.0"
             },
             "optionalDependencies": {
-                "@rolldown/binding-android-arm64": "1.2.4",
-                "@rolldown/binding-darwin-arm64": "1.2.4",
-                "@rolldown/binding-darwin-x64": "1.2.4",
-                "@rolldown/binding-freebsd-x64": "1.2.4",
-                "@rolldown/binding-linux-arm-gnueabihf": "1.2.4",
-                "@rolldown/binding-linux-arm64-gnu": "1.2.4",
-                "@rolldown/binding-linux-arm64-musl": "1.2.4",
-                "@rolldown/binding-linux-ppc64-gnu": "1.2.4",
-                "@rolldown/binding-linux-s390x-gnu": "1.2.4",
-                "@rolldown/binding-linux-x64-gnu": "1.2.4",
-                "@rolldown/binding-linux-x64-musl": "1.2.4",
-                "@rolldown/binding-openharmony-arm64": "1.2.4",
-                "@rolldown/binding-win32-arm64-msvc": "1.2.4",
-                "@rolldown/binding-win32-x64-msvc": "1.2.4"
+                "@rolldown/binding-android-arm-eabi": "1.2.14",
+                "@rolldown/binding-android-arm64": "1.2.14",
+                "@rolldown/binding-darwin-arm64": "1.2.14",
+                "@rolldown/binding-darwin-x64": "1.2.14",
+                "@rolldown/binding-freebsd-x64": "1.2.14",
+                "@rolldown/binding-linux-arm-gnueabihf": "1.2.14",
+                "@rolldown/binding-linux-arm64-gnu": "1.2.14",
+                "@rolldown/binding-linux-arm64-musl": "1.2.14",
+                "@rolldown/binding-linux-ppc64-gnu": "1.2.14",
+                "@rolldown/binding-linux-s390x-gnu": "1.2.14",
+                "@rolldown/binding-linux-x64-gnu": "1.2.14",
+                "@rolldown/binding-linux-x64-musl": "1.2.14",
+                "@rolldown/binding-openharmony-arm64": "1.2.14",
+                "@rolldown/binding-win32-arm64-msvc": "1.2.14",
+                "@rolldown/binding-win32-x64-msvc": "1.2.14"
             }
         },
         "node_modules/saxes": {
@@ -5615,9 +5557,9 @@
             }
         },
         "node_modules/scheduler": {
-            "version": "0.27.0",
-            "resolved": "https://registry.npmjs.org/scheduler/-/scheduler-0.27.0.tgz",
-            "integrity": "sha512-eNv+WrVbKu1f3vbYJT/xtiF5syA5HPIMtf9IgY/nKg0sWqzAUEvqY/xm7OcZc/qafLx/iO9FgOmeSAp4v5ti/Q==",
+            "version": "0.28.0",
+            "resolved": "https://registry.npmjs.org/scheduler/-/scheduler-0.28.0.tgz",
+            "integrity": "sha512-juorfCmIkIw8tT+p5BXSm6PJjQF/ycEYmKyzURCIt/RaZIhL+PulbQ9Yu2z1HdOJDdqDTlxA1+xKBmHXJsczAw==",
             "license": "MIT"
         },
         "node_modules/set-cookie-parser": {
@@ -5686,17 +5628,10 @@
             "dev": true,
             "license": "MIT"
         },
-        "node_modules/siginfo": {
-            "version": "2.0.0",
-            "resolved": "https://registry.npmjs.org/siginfo/-/siginfo-2.0.0.tgz",
-            "integrity": "sha512-ybx0WO1/8bSBLEWXZvEd7gMW3Sn3JFlW3TvX1nREbDLRNQNaeNN8WK0meBwPdAaOI7TtRRRJn/Es1zhrrCHu7g==",
-            "dev": true,
-            "license": "ISC"
-        },
         "node_modules/simple-icons": {
-            "version": "16.28.0",
-            "resolved": "https://registry.npmjs.org/simple-icons/-/simple-icons-16.28.0.tgz",
-            "integrity": "sha512-sQPR5AtK/ijRjou7zw7mlLp08oB6FH7i0lOy5XJ2zp9mJs/yejgiOn7KvQoe2q4YJIx6VmgUSW5AOefebPt5kg==",
+            "version": "16.35.0",
+            "resolved": "https://registry.npmjs.org/simple-icons/-/simple-icons-16.35.0.tgz",
+            "integrity": "sha512-TCfl/2+GTrx0nCo4pEWGvxhOb8c6NsqOU1OpwjtF4lwJAthB8IYVD0fuIMjLMg6JFuG1YBO0t1iETQqJLqkoJA==",
             "funding": [
                 {
                     "type": "opencollective",
@@ -5729,25 +5664,18 @@
             }
         },
         "node_modules/source-map-js": {
-            "version": "1.2.1",
-            "resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.2.1.tgz",
-            "integrity": "sha512-UXWMKhLOwVKb728IUtQPXxfYU+usdybtUrK/8uGE8CQMvrhOpwvzDBwj0QhSL7MQc7vIsISBG8VQ8+IDQxpfQA==",
+            "version": "1.2.2",
+            "resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.2.2.tgz",
+            "integrity": "sha512-KGj/8Y43x35aZVDtt+J4mK1hoLGHULMYfSkODJNQjNDC3oW1PqPoxMwo0pLUsWM/UEGzON/NxeHywEfNXNP3Vw==",
             "license": "BSD-3-Clause",
             "engines": {
                 "node": ">=0.10.0"
             }
         },
-        "node_modules/stackback": {
-            "version": "0.0.2",
-            "resolved": "https://registry.npmjs.org/stackback/-/stackback-0.0.2.tgz",
-            "integrity": "sha512-1XMJE5fQo1jGH6Y/7ebnwPOBEkIEnT4QF32d5R1+VXdXveM0IBMJt8zfaxX1P3QhVwrYe+576+jkANtSS2mBbw==",
-            "dev": true,
-            "license": "MIT"
-        },
         "node_modules/std-env": {
-            "version": "4.2.0",
-            "resolved": "https://registry.npmjs.org/std-env/-/std-env-4.2.0.tgz",
-            "integrity": "sha512-oCUKSupKTHX53EyjDtuZQ64pjLJ6yYCtpmEw0goYxtjG9KpbRe8KAsl2tBUGU9DyMcJ0RwJ8GqJAFzMXcXW1Rw==",
+            "version": "4.3.0",
+            "resolved": "https://registry.npmjs.org/std-env/-/std-env-4.3.0.tgz",
+            "integrity": "sha512-OtU/EgQ1kIm5KwqQpBC6ZEMXrZRui11w8zgfTWp8cdO9B8OaPsbA8bTHO2P+HNo1VlUTGMVBwPhydu6poeXiag==",
             "dev": true,
             "license": "MIT"
         },
@@ -5787,9 +5715,9 @@
             "license": "ISC"
         },
         "node_modules/swagger-typescript-api": {
-            "version": "13.12.6",
-            "resolved": "https://registry.npmjs.org/swagger-typescript-api/-/swagger-typescript-api-13.12.6.tgz",
-            "integrity": "sha512-BFnSbchubRZrxxBRKy506tHBL0//durBph8ZZohZ2RQg/BKOEGm449YMAbSM5DDTwqNpTUPhgCT59S/9d84pdQ==",
+            "version": "13.13.0",
+            "resolved": "https://registry.npmjs.org/swagger-typescript-api/-/swagger-typescript-api-13.13.0.tgz",
+            "integrity": "sha512-4CEj48R1Kk3Zvul4c8NVeLOUQ86WIRq1MgqRaB12jKI70IT/UUc4/xn+vd9pWK+I8eRALX2UnUI1ld0YQHn16A==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -5902,13 +5830,6 @@
                 "react": "^16.11.0 || ^17.0.0 || ^18.0.0 || ^19.0.0"
             }
         },
-        "node_modules/symbol-tree": {
-            "version": "3.2.4",
-            "resolved": "https://registry.npmjs.org/symbol-tree/-/symbol-tree-3.2.4.tgz",
-            "integrity": "sha512-9QNk5KwDF+Bvz+PyObkmSYjI5ksVUYtjW7AU22r2NKcfLJcXp96hkDWU3+XndOsUb+AQ9QhfzfCT2O+CNWT5Tw==",
-            "dev": true,
-            "license": "MIT"
-        },
         "node_modules/tagged-tag": {
             "version": "1.0.0",
             "resolved": "https://registry.npmjs.org/tagged-tag/-/tagged-tag-1.0.0.tgz",
@@ -5923,9 +5844,9 @@
             }
         },
         "node_modules/tailwind-merge": {
-            "version": "3.6.0",
-            "resolved": "https://registry.npmjs.org/tailwind-merge/-/tailwind-merge-3.6.0.tgz",
-            "integrity": "sha512-uxL7qAVQriqRQPAyK3pj66VqskWqoZ37PW94jwOTwNfq/z9oyu1V+eqrZqtR2+fCiXdYOZe/Modt8GtvqNzu+w==",
+            "version": "3.7.0",
+            "resolved": "https://registry.npmjs.org/tailwind-merge/-/tailwind-merge-3.7.0.tgz",
+            "integrity": "sha512-XPPUyAc+cvspz3lHTcR/QgPfW2A0lv/xQNIjX3HGhLR+Nq2lHaLq5MtTesHn8GUr3W3DguT2KT5x3NVgRtYwmA==",
             "license": "MIT",
             "funding": {
                 "type": "github",
@@ -5961,16 +5882,19 @@
             }
         },
         "node_modules/tinybench": {
-            "version": "2.9.0",
-            "resolved": "https://registry.npmjs.org/tinybench/-/tinybench-2.9.0.tgz",
-            "integrity": "sha512-0+DUvqWMValLmha6lr4kD8iAMK1HzV0/aKnCtWb9v9641TnP/MFb7Pc2bxoxQjTXAErryXVgUOfv2YqNllqGeg==",
+            "version": "6.2.2",
+            "resolved": "https://registry.npmjs.org/tinybench/-/tinybench-6.2.2.tgz",
+            "integrity": "sha512-nIZ2N2dFpjBsg2hgitKu7mA+FvsIJuGJOwysRngmVRRmWgR/UyPjwJj8c/fT/dhm8EkHnF5EOogRf+0Z2qrimA==",
             "dev": true,
-            "license": "MIT"
+            "license": "MIT",
+            "engines": {
+                "node": ">=20.0.0"
+            }
         },
         "node_modules/tinyexec": {
-            "version": "1.3.0",
-            "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.3.0.tgz",
-            "integrity": "sha512-QKAl9m8gWWGHV8jZcPeym6j+XULi6tOf1mT83WYJ4Lk2ytW/uwAWkrP0uFsdoYMdueVJ0qs26wZ+23xeB4ibNQ==",
+            "version": "1.3.1",
+            "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.3.1.tgz",
+            "integrity": "sha512-GCvB3aoys96IuDFBMcTB46JOR6mdMtAToqwiW8JlWhsoh1mhHi/xn9ss/Dg7N555GiJyEt2qzoG/NHCwM6h1EA==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -5994,33 +5918,23 @@
                 "url": "https://github.com/sponsors/SuperchupuDev"
             }
         },
-        "node_modules/tinyrainbow": {
-            "version": "3.1.1",
-            "resolved": "https://registry.npmjs.org/tinyrainbow/-/tinyrainbow-3.1.1.tgz",
-            "integrity": "sha512-yau8yJdTt989Mm0Bd/236QnzEiPf2xLLTqUZRUJOo/3CB078LSwzei343DgtJVmfJKJE3TMINY1u42SQsP6mXw==",
-            "dev": true,
-            "license": "MIT",
-            "engines": {
-                "node": ">=14.0.0"
-            }
-        },
         "node_modules/tldts": {
-            "version": "7.4.10",
-            "resolved": "https://registry.npmjs.org/tldts/-/tldts-7.4.10.tgz",
-            "integrity": "sha512-GgouD1B+sWwvkaEq8vXC15DjQitxbvs12oIXELpconwm+Tg3zfcEv4jgzq3vtKverDXsg3VI8aRgNL2Nra0Iog==",
+            "version": "7.4.18",
+            "resolved": "https://registry.npmjs.org/tldts/-/tldts-7.4.18.tgz",
+            "integrity": "sha512-somxA8xKAUzlAxl0TX/jMSYIbRNFIVGnI96pVGJPeMc5BsHmfVXn6mOJT6U++ELnl04eGfzpfcEuZe8WiASkXg==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "tldts-core": "^7.4.10"
+                "tldts-core": "^7.4.18"
             },
             "bin": {
                 "tldts": "bin/cli.js"
             }
         },
         "node_modules/tldts-core": {
-            "version": "7.4.10",
-            "resolved": "https://registry.npmjs.org/tldts-core/-/tldts-core-7.4.10.tgz",
-            "integrity": "sha512-KnQjp53ZekKgm/r3l+u8kJGGzYgrWdP8+Mql7a4vijh2WE0IrZWspQj/TpTxDho/YxO+AnOZnIjQcCD+q6iJsw==",
+            "version": "7.4.18",
+            "resolved": "https://registry.npmjs.org/tldts-core/-/tldts-core-7.4.18.tgz",
+            "integrity": "sha512-KI2PKvCmvQI/xD6ypPqkU0i7oxNXR/O58RLRaHR4svsgVUQ2JE/XC8BtMbG6PSehD27I8sZJRcC1ASnCy6lp3g==",
             "dev": true,
             "license": "MIT"
         },
@@ -6038,16 +5952,16 @@
             }
         },
         "node_modules/tr46": {
-            "version": "6.0.0",
-            "resolved": "https://registry.npmjs.org/tr46/-/tr46-6.0.0.tgz",
-            "integrity": "sha512-bLVMLPtstlZ4iMQHpFHTR7GAGj2jxi8Dg0s2h2MafAE4uSWF98FC/3MomU51iQAMf8/qDUbKWf5GxuvvVcXEhw==",
+            "version": "7.0.0",
+            "resolved": "https://registry.npmjs.org/tr46/-/tr46-7.0.0.tgz",
+            "integrity": "sha512-BcDSDW+SIGWVOns1Zm6Yg91q9AEj7eaID0QDY9oIqJD1A8dscNwMcl9Sms2DeuWCNov1X0/oXanHGYQBSLwZsg==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
                 "punycode": "^2.3.1"
             },
             "engines": {
-                "node": ">=20"
+                "node": "^22.14.0 || >=24.0.0"
             }
         },
         "node_modules/tslib": {
@@ -6057,9 +5971,9 @@
             "license": "0BSD"
         },
         "node_modules/type-fest": {
-            "version": "5.8.0",
-            "resolved": "https://registry.npmjs.org/type-fest/-/type-fest-5.8.0.tgz",
-            "integrity": "sha512-YGYEVz3Fm5iy/AybuA0oyNFq7H4CgQNfRp/qfe8nurE1kuCeNm3/vfm9X4Mtl+qLyaKJUh5xrFZwogr41SMjYA==",
+            "version": "5.10.0",
+            "resolved": "https://registry.npmjs.org/type-fest/-/type-fest-5.10.0.tgz",
+            "integrity": "sha512-NoSdpq/WEiAg5sjmBkmV/hfxv6HJH4NqPNrqjtSO5CwRmpsDfaf4begxW34KdJykH/l1yHtwBWQkCRdoXO8mPA==",
             "dev": true,
             "license": "(MIT OR CC0-1.0)",
             "dependencies": {
@@ -6108,9 +6022,9 @@
             }
         },
         "node_modules/undici": {
-            "version": "8.10.0",
-            "resolved": "https://registry.npmjs.org/undici/-/undici-8.10.0.tgz",
-            "integrity": "sha512-HvltHd7avK13QIw/oLe4qoOLyoVSoafqJ2jYOrtMRBkbYT31eiBQ8O0ehRKZiEZCMEyLFQNIADpgCWC5fALvYQ==",
+            "version": "8.12.1",
+            "resolved": "https://registry.npmjs.org/undici/-/undici-8.12.1.tgz",
+            "integrity": "sha512-usz3OVQBeh1LxNn0DzU0voLXMgn5CU/WUdpBsY6Ti5afNao+vTkmn4H/NxoXolc10cOqe2+YIG0Hspq2rsl64w==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -6118,16 +6032,16 @@
             }
         },
         "node_modules/undici-types": {
-            "version": "8.3.0",
-            "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-8.3.0.tgz",
-            "integrity": "sha512-j375ScV60dom+YkPFIfTLcOiPxkN/buHz5GobjLhixFuANaNs3C9l4GmrWqejgXWJ7BbJcFYpTEUkS1Ge8bpZQ==",
+            "version": "8.9.0",
+            "resolved": "https://registry.npmjs.org/undici-types/-/undici-types-8.9.0.tgz",
+            "integrity": "sha512-KTDyRTYX8sWmKXAikPHHSyc63CRPETMctyjKFupcC6OBLXT3xsN0e9aF7m+mIXutFWpUXuedtowG7iLOzp0kQg==",
             "dev": true,
             "license": "MIT"
         },
         "node_modules/update-browserslist-db": {
-            "version": "1.3.1",
-            "resolved": "https://registry.npmjs.org/update-browserslist-db/-/update-browserslist-db-1.3.1.tgz",
-            "integrity": "sha512-ZZ61DsRsOnakl74HAmp3oSN4aXUmEWXf+i/yv0h7tIBfICc3VdrFErQKUUKPgu3AMsTUMbcongALEN4l6GSUrQ==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/update-browserslist-db/-/update-browserslist-db-1.3.4.tgz",
+            "integrity": "sha512-t8wonIOdQyOjtPd2VktlBu6QjTVTks6v8bSi7kd0r2Vll8TK1JYDZtRRdbmCHOAMphkZgrzK+L+vXK4pyZ8t4A==",
             "dev": true,
             "funding": [
                 {
@@ -6199,9 +6113,9 @@
             }
         },
         "node_modules/use-sync-external-store": {
-            "version": "1.6.0",
-            "resolved": "https://registry.npmjs.org/use-sync-external-store/-/use-sync-external-store-1.6.0.tgz",
-            "integrity": "sha512-Pp6GSwGP/NrPIrxVFAIkOQeyw8lFenOHijQWkUTrDvrF4ALqylP2C/KCkeS9dpUM3KvYRQhna5vt7IL95+ZQ9w==",
+            "version": "1.7.0",
+            "resolved": "https://registry.npmjs.org/use-sync-external-store/-/use-sync-external-store-1.7.0.tgz",
+            "integrity": "sha512-6L+EeigHMQhdaIPNIFUKwfWJSwWFQ8gJbJ2DLOs5sDIegTwR9fRxvnM3uciHKjIZhFz+KAv2emhWMRvDmMcY8A==",
             "license": "MIT",
             "peerDependencies": {
                 "react": "^16.8.0 || ^17.0.0 || ^18.0.0 || ^19.0.0"
@@ -6221,16 +6135,16 @@
             }
         },
         "node_modules/vite": {
-            "version": "8.2.1",
-            "resolved": "https://registry.npmjs.org/vite/-/vite-8.2.1.tgz",
-            "integrity": "sha512-EU/eS7BH3XROHh2YnBefjM6DBKA6ZeMZEYQbj7NLWg5wHYlhB8B/Mayd5XsgWq+NFYccDOTemRpdETWR6Ka/lw==",
+            "version": "8.3.4",
+            "resolved": "https://registry.npmjs.org/vite/-/vite-8.3.4.tgz",
+            "integrity": "sha512-IftLE8phJhdNRIGNEV4JCCvfNScoZQVfcXaN8TQropWGJtOHcu+iAB9pHcuGvmEb/kddw0LBe/jS8ztdC6xdiQ==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
                 "lightningcss": "^1.33.0",
-                "picomatch": "^4.0.5",
-                "postcss": "^8.5.25",
-                "rolldown": "~1.2.1",
+                "picomatch": "^4.0.7",
+                "postcss": "^8.5.29",
+                "rolldown": "~1.2.12",
                 "tinyglobby": "^0.2.17"
             },
             "bin": {
@@ -6247,7 +6161,7 @@
             },
             "peerDependencies": {
                 "@types/node": "^20.19.0 || >=22.12.0",
-                "@vitejs/devtools": "^0.4.0",
+                "@vitejs/devtools": "^0.7.1",
                 "esbuild": "^0.27.0 || ^0.28.0",
                 "jiti": ">=1.21.0",
                 "less": "^4.0.0",
@@ -6298,21 +6212,6 @@
                 }
             }
         },
-        "node_modules/vite/node_modules/fsevents": {
-            "version": "2.3.3",
-            "resolved": "https://registry.npmjs.org/fsevents/-/fsevents-2.3.3.tgz",
-            "integrity": "sha512-5xoDfX+fL7faATnagmWPpbFtwh/R77WmMMqqHGS65C3vvB0YHrgF+B1YmZ3441tMj5n63k0212XNoJwzlhffQw==",
-            "dev": true,
-            "hasInstallScript": true,
-            "license": "MIT",
-            "optional": true,
-            "os": [
-                "darwin"
-            ],
-            "engines": {
-                "node": "^8.16.0 || ^10.6.0 || >=11.0.0"
-            }
-        },
         "node_modules/vite/node_modules/lightningcss": {
             "version": "1.33.0",
             "resolved": "https://registry.npmjs.org/lightningcss/-/lightningcss-1.33.0.tgz",
@@ -6586,39 +6485,61 @@
                 "url": "https://opencollective.com/parcel"
             }
         },
+        "node_modules/vite/node_modules/postcss": {
+            "version": "8.5.30",
+            "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.30.tgz",
+            "integrity": "sha512-zkd+e9S1AQHhmaBKye9zlFHWjOwVgqXl1q3ECYy8561K7qxR2cREf/STLskulBFd78k6AOFeA+ff1TtEzk9bAA==",
+            "dev": true,
+            "funding": [
+                {
+                    "type": "opencollective",
+                    "url": "https://opencollective.com/postcss/"
+                },
+                {
+                    "type": "tidelift",
+                    "url": "https://tidelift.com/funding/github/npm/postcss"
+                },
+                {
+                    "type": "github",
+                    "url": "https://github.com/sponsors/ai"
+                }
+            ],
+            "license": "MIT",
+            "dependencies": {
+                "nanoid": "^3.3.20",
+                "picocolors": "^1.1.1",
+                "source-map-js": "^1.2.2"
+            },
+            "engines": {
+                "node": "^10 || ^12 || >=14"
+            }
+        },
         "node_modules/vitest": {
-            "version": "4.1.10",
-            "resolved": "https://registry.npmjs.org/vitest/-/vitest-4.1.10.tgz",
-            "integrity": "sha512-R9jUTe5S4Qb0HCd4TNqpC7oGcrMssMRGXLW80ubjWsW9VH5GF8y1Y0SFLY9AbqSk6nt0PnOx4H4WNJYZ13GUPw==",
+            "version": "5.0.4",
+            "resolved": "https://registry.npmjs.org/vitest/-/vitest-5.0.4.tgz",
+            "integrity": "sha512-z0WxZRV2Sg48wF0FSgMq3TFG8JS38/Qr96vZVZdX6+Em9raQTvnXQvdTFJe2m3rfyJnEHeHQ/snceIdi8D1pVg==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@vitest/expect": "4.1.10",
-                "@vitest/mocker": "4.1.10",
-                "@vitest/pretty-format": "4.1.10",
-                "@vitest/runner": "4.1.10",
-                "@vitest/snapshot": "4.1.10",
-                "@vitest/spy": "4.1.10",
-                "@vitest/utils": "4.1.10",
-                "es-module-lexer": "^2.0.0",
-                "expect-type": "^1.3.0",
-                "magic-string": "^0.30.21",
-                "obug": "^2.1.1",
-                "pathe": "^2.0.3",
-                "picomatch": "^4.0.3",
-                "std-env": "^4.0.0-rc.1",
-                "tinybench": "^2.9.0",
-                "tinyexec": "^1.0.2",
-                "tinyglobby": "^0.2.15",
-                "tinyrainbow": "^3.1.0",
-                "vite": "^6.0.0 || ^7.0.0 || ^8.0.0",
-                "why-is-node-running": "^2.3.0"
+                "@types/chai": "^5.2.2",
+                "@vitest/mocker": "5.0.4",
+                "chai": "^6.3.0",
+                "es-module-lexer": "^2.3.2",
+                "expect-type": "^1.4.0",
+                "magic-string": "^1.4.3",
+                "obug": "^3.0.0",
+                "picomatch": "^4.0.7",
+                "std-env": "^4.3.0",
+                "tinybench": "^6.2.2",
+                "tinyexec": "^1.3.1",
+                "tinyglobby": "^0.2.17",
+                "why-is-node-running": "3.2.1"
             },
             "bin": {
                 "vitest": "vitest.mjs"
             },
             "engines": {
-                "node": "^20.0.0 || ^22.0.0 || >=24.0.0"
+                "node": "^22.12.0 || ^24.0.0 || >=26.0.0"
             },
             "funding": {
                 "url": "https://opencollective.com/vitest"
@@ -6626,16 +6547,16 @@
             "peerDependencies": {
                 "@edge-runtime/vm": "*",
                 "@opentelemetry/api": "^1.9.0",
-                "@types/node": "^20.0.0 || ^22.0.0 || >=24.0.0",
-                "@vitest/browser-playwright": "4.1.10",
-                "@vitest/browser-preview": "4.1.10",
-                "@vitest/browser-webdriverio": "4.1.10",
-                "@vitest/coverage-istanbul": "4.1.10",
-                "@vitest/coverage-v8": "4.1.10",
-                "@vitest/ui": "4.1.10",
+                "@types/node": "^22.0.0 || >=24.0.0",
+                "@vitest/browser-playwright": "5.0.4",
+                "@vitest/browser-preview": "5.0.4",
+                "@vitest/browser-webdriverio": "^5.0.0-beta.5 || >=5.0.0",
+                "@vitest/coverage-istanbul": "5.0.4",
+                "@vitest/coverage-v8": "5.0.4",
+                "@vitest/ui": "5.0.4",
                 "happy-dom": "*",
                 "jsdom": "*",
-                "vite": "^6.0.0 || ^7.0.0 || ^8.0.0"
+                "vite": "^6.4.0 || ^7.0.0 || ^8.0.0"
             },
             "peerDependenciesMeta": {
                 "@edge-runtime/vm": {
@@ -6676,17 +6597,27 @@
                 }
             }
         },
+        "node_modules/vitest/node_modules/magic-string": {
+            "version": "1.4.3",
+            "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-1.4.3.tgz",
+            "integrity": "sha512-z12OxmaPGE0F4xlpGdjuAUckipLpQlTAuAmyGhNoD7ODpYUzvDfvtxUbjM/jwznyP178oju/KDdyi220wNJ0RQ==",
+            "dev": true,
+            "license": "MIT",
+            "dependencies": {
+                "@jridgewell/sourcemap-codec": "^1.6.0"
+            }
+        },
         "node_modules/w3c-xmlserializer": {
-            "version": "5.0.0",
-            "resolved": "https://registry.npmjs.org/w3c-xmlserializer/-/w3c-xmlserializer-5.0.0.tgz",
-            "integrity": "sha512-o8qghlI8NZHU1lLPrpi2+Uq7abh4GGPpYANlalzWxyWteJOCsr/P+oPBA49TOLu5FTZO4d3F9MnWJfiMo4BkmA==",
+            "version": "6.0.0",
+            "resolved": "https://registry.npmjs.org/w3c-xmlserializer/-/w3c-xmlserializer-6.0.0.tgz",
+            "integrity": "sha512-4Nsy8K5Tr6SPDH9jhKJOHf7ChDrc1zufZTVSF7x72hwuEXBqxqk9G6cK+K2NRUtB3iELRJqjXb4JPDMBjMTl2Q==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
                 "xml-name-validator": "^5.0.0"
             },
             "engines": {
-                "node": ">=18"
+                "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
             }
         },
         "node_modules/webidl-conversions": {
@@ -6710,14 +6641,14 @@
             }
         },
         "node_modules/whatwg-url": {
-            "version": "17.1.0",
-            "resolved": "https://registry.npmjs.org/whatwg-url/-/whatwg-url-17.1.0.tgz",
-            "integrity": "sha512-3GeworPmc2ZfEEHP7lEbUfBX/L75wdEsi0rLNhXcXxnoN5jyq0SL5gCy06SGW2cyTIZdTvWIDQNQoza++vKeaw==",
+            "version": "17.3.0",
+            "resolved": "https://registry.npmjs.org/whatwg-url/-/whatwg-url-17.3.0.tgz",
+            "integrity": "sha512-KwOAJrpf+GTgBvcBQJcP38sMF0DsQKdwtG+TxM2pW44P6E5k0hDbWrDmyuJDIF0Uef0aQq0ZoJs+5oI+k8ddhg==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@exodus/bytes": "^1.15.1",
-                "tr46": "^6.0.0",
+                "@exodus/bytes": "^1.16.0",
+                "tr46": "^7.0.0",
                 "webidl-conversions": "^8.0.1"
             },
             "engines": {
@@ -6725,20 +6656,16 @@
             }
         },
         "node_modules/why-is-node-running": {
-            "version": "2.3.0",
-            "resolved": "https://registry.npmjs.org/why-is-node-running/-/why-is-node-running-2.3.0.tgz",
-            "integrity": "sha512-hUrmaWBdVDcxvYqnyh09zunKzROWjbZTiNy8dBEjkS7ehEDQibXJ7XvlmtbwuTclUiIyN+CyXQD4Vmko8fNm8w==",
+            "version": "3.2.1",
+            "resolved": "https://registry.npmjs.org/why-is-node-running/-/why-is-node-running-3.2.1.tgz",
+            "integrity": "sha512-Tb2FUhB4vUsGQlfSquQLYkApkuPAFQXGFzxWKHHumVz2dK+X1RUm/HnID4+TfIGYJ1kTcwOaCk/buYCEJr6YjQ==",
             "dev": true,
             "license": "MIT",
-            "dependencies": {
-                "siginfo": "^2.0.0",
-                "stackback": "0.0.2"
-            },
             "bin": {
                 "why-is-node-running": "cli.js"
             },
             "engines": {
-                "node": ">=8"
+                "node": ">=20.11"
             }
         },
         "node_modules/wrap-ansi": {
@@ -6803,9 +6730,9 @@
             }
         },
         "node_modules/yaml": {
-            "version": "2.9.0",
-            "resolved": "https://registry.npmjs.org/yaml/-/yaml-2.9.0.tgz",
-            "integrity": "sha512-2AvhNX3mb8zd6Zy7INTtSpl1F15HW6Wnqj0srWlkKLcpYl/gMIMJiyuGq2KeI2YFxUPjdlB+3Lc10seMLtL4cA==",
+            "version": "2.9.1",
+            "resolved": "https://registry.npmjs.org/yaml/-/yaml-2.9.1.tgz",
+            "integrity": "sha512-3NxN8+78OdzbT7C/WjGsyfPAtJaN3FNDsWxv7Y7mcDsT/oOmgW8BpyQQFFBnvZE3j9Y2Sdz1ULFLezL7Eb2yFw==",
             "dev": true,
             "license": "ISC",
             "bin": {
@@ -6894,9 +6821,9 @@
             }
         },
         "node_modules/zod": {
-            "version": "4.4.3",
-            "resolved": "https://registry.npmjs.org/zod/-/zod-4.4.3.tgz",
-            "integrity": "sha512-ytENFjIJFl2UwYglde2jchW2Hwm4GJFLDiSXWdTrJQBIN9Fcyp7n4DhxJEiWNAJMV1/BqWfW/kkg71UDcHJyTQ==",
+            "version": "4.6.7",
+            "resolved": "https://registry.npmjs.org/zod/-/zod-4.6.7.tgz",
+            "integrity": "sha512-g8W2D2kU6a8untc053fX1uVBKzM7yqAxW/3zwk83+6RyF2+SKOuV+c0wBDhUwzV1PaGapmZH+rmcUzPf+3CGwg==",
             "license": "MIT",
             "funding": {
                 "url": "https://github.com/sponsors/colinhacks"
diff --git a/pkgs/by-name/ne/nezha-theme-admin/package.nix b/pkgs/by-name/ne/nezha-theme-admin/package.nix
index 1602635a2be8..53961c8e5563 100644
--- a/pkgs/by-name/ne/nezha-theme-admin/package.nix
+++ b/pkgs/by-name/ne/nezha-theme-admin/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "nezha-theme-admin";
-  version = "2.3.4";
+  version = "2.3.8";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "admin-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cjq0dwIUsT4iNcatzwxOaMMJ9dpjNmSShjHBBXW6neA=";
+    hash = "sha256-imwUshw63OiFMEX/03zG7V+7nOxiXortk5LHsQ914Lk=";
   };
 
   # TODO: Remove after upstream fixes resolved missing.
@@ -20,7 +20,7 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-I3CHLDa/EpuM2iUOsBNg4z3yw3VACJvO2W0vBL84pUk=";
+  npmDepsHash = "sha256-YT94AeqTWQSfmIGNPaG0zpy2ZsD7zJ6sFTea+FRbop8=";
   npmPackFlags = [ "--ignore-scripts" ];
   npmBuildScript = "build-ignore-error";
 
