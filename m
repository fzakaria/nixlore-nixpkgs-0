From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nezha-theme-admin: 2.3.5 -> 2.3.6
Date: Wed, 09 Sep 2026 12:28:48 +0000
Message-ID: <561588.patch.298749a56738@nixpkgs.nixlore.dev>
In-Reply-To: <561588@nixpkgs.nixlore.dev>
References: <561588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561588/commits/298749a56738ec9d9197fb69b5c34cea1b8ea190
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/nezha-theme-admin/package-lock.json    | 533 ++++++++----------
 pkgs/by-name/ne/nezha-theme-admin/package.nix |   6 +-
 2 files changed, 228 insertions(+), 311 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-theme-admin/package-lock.json b/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
index 6cffee0335b6..157015fb12ac 100644
--- a/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
+++ b/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
@@ -24,7 +24,7 @@
                 "@radix-ui/react-switch": "^1.3.7",
                 "@radix-ui/react-tabs": "^1.1.21",
                 "@tailwindcss/postcss": "^4.3.3",
-                "@tanstack/react-table": "^9.1.2",
+                "@tanstack/react-table": "^9.2.4",
                 "@trivago/prettier-plugin-sort-imports": "^6.0.2",
                 "@types/luxon": "^3.7.5",
                 "@xterm/addon-fit": "^0.11.0",
@@ -34,47 +34,47 @@
                 "cmdk": "^1.1.1",
                 "copy-to-clipboard": "^4.0.2",
                 "date-fns": "^4.4.0",
-                "framer-motion": "^13.1.1",
-                "i18next": "^26.4.0",
+                "framer-motion": "^13.2.0",
+                "i18next": "^26.4.2",
                 "i18next-browser-languagedetector": "^8.2.1",
                 "jotai-zustand": "^0.6.0",
-                "lucide-react": "^1.34.0",
+                "lucide-react": "^1.43.0",
                 "luxon": "^3.7.2",
                 "next-themes": "^0.4.6",
                 "prettier-plugin-tailwindcss": "^0.8.1",
                 "react": "^19.2.8",
                 "react-day-picker": "^10.0.1",
                 "react-dom": "^19.2.8",
-                "react-hook-form": "^7.86.0",
-                "react-i18next": "^17.0.12",
-                "react-router-dom": "^7.18.2",
-                "react-virtuoso": "^4.18.12",
-                "simple-icons": "^16.28.0",
+                "react-hook-form": "^7.87.0",
+                "react-i18next": "^17.0.13",
+                "react-router-dom": "^7.18.3",
+                "react-virtuoso": "^4.18.13",
+                "simple-icons": "^16.30.0",
                 "sonner": "^2.0.8",
                 "swr": "^2.5.1",
                 "tailwind-merge": "^3.6.0",
                 "tailwindcss-animate": "^1.0.7",
                 "vaul": "^1.1.2",
-                "zod": "^4.4.3",
+                "zod": "^4.5.4",
                 "zustand": "^5.0.15"
             },
             "devDependencies": {
-                "@playwright/test": "^1.62.1",
+                "@playwright/test": "^1.63.0",
                 "@testing-library/dom": "^10.4.1",
-                "@testing-library/react": "^16.3.2",
-                "@types/node": "^26.3.0",
+                "@testing-library/react": "^16.3.3",
+                "@types/node": "^26.5.0",
                 "@types/react": "^19.2.18",
-                "@types/react-dom": "^19.2.5",
-                "@vitejs/plugin-react": "^6.1.0",
-                "autoprefixer": "^10.5.4",
+                "@types/react-dom": "^19.2.7",
+                "@vitejs/plugin-react": "^6.1.1",
+                "autoprefixer": "^10.5.5",
                 "jsdom": "^30.0.1",
-                "oxlint": "1.80.0",
-                "postcss": "8.5.26",
+                "oxlint": "1.82.0",
+                "postcss": "8.5.28",
                 "swagger-typescript-api": "^13.12.6",
                 "tailwindcss": "4.3.3",
                 "typescript": "~7.0.2",
                 "vite": "^8.2.2",
-                "vitest": "^4.1.11"
+                "vitest": "^5.0.0"
             }
         },
         "node_modules/@alloc/quick-lru": {
@@ -439,9 +439,9 @@
             }
         },
         "node_modules/@csstools/css-syntax-patches-for-csstree": {
-            "version": "1.1.12",
-            "resolved": "https://registry.npmjs.org/@csstools/css-syntax-patches-for-csstree/-/css-syntax-patches-for-csstree-1.1.12.tgz",
-            "integrity": "sha512-3vLQK+dXxhBMR2Wx99PTCifE+vHtW2ndZWyla8yK813ev6oGhyn8Lja8jCyGAWTJ+LEYZK7EVtJxrDj8ztevJw==",
+            "version": "1.1.13",
+            "resolved": "https://registry.npmjs.org/@csstools/css-syntax-patches-for-csstree/-/css-syntax-patches-for-csstree-1.1.13.tgz",
+            "integrity": "sha512-i9ZylF5QNhmNfPA9l0vHAWK4kPrbIp6g9lKgaiIFsIBz2F/WNB7OLrzlNNcCOm+h42bkaSD2v1PG+IBPHhc3ZA==",
             "dev": true,
             "funding": [
                 {
@@ -718,9 +718,9 @@
             }
         },
         "node_modules/@oxlint/binding-android-arm-eabi": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm-eabi/-/binding-android-arm-eabi-1.80.0.tgz",
-            "integrity": "sha512-RM3Plj+biQpxa5d1GOOX6ciDlcUROmm4OZ/pLTpitkQt2mJv4jhtY4cbgaetOm5UKWZe05/TGQ6o1Vl8EOHkrA==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm-eabi/-/binding-android-arm-eabi-1.82.0.tgz",
+            "integrity": "sha512-a3LB+C5Dsj5b/qtmG/mv5WrzuiXEpg1KF5nXWcEvaoN5TYAqkIvxPOwTPp3Jy/FoGpRo8zsTFhMElMXfeoOEzA==",
             "cpu": [
                 "arm"
             ],
@@ -735,9 +735,9 @@
             }
         },
         "node_modules/@oxlint/binding-android-arm64": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm64/-/binding-android-arm64-1.80.0.tgz",
-            "integrity": "sha512-YlO5JEf0Yr2bUUlu8O8daVcUxtcGGbcSmyV7E7nSbJbfAdxTE0PFPwgnIlw7wXJaTYjb+qs5hI5q3jxUkI7cAw==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm64/-/binding-android-arm64-1.82.0.tgz",
+            "integrity": "sha512-OBlhRgNqFblGpGenno/aqOfJLOkQ2B8Ig3iDAalfn0H8hJGZKXPeexCRTDm6uwv6YUjSA9Xnwt1y/Bgj5ZH8uw==",
             "cpu": [
                 "arm64"
             ],
@@ -752,9 +752,9 @@
             }
         },
         "node_modules/@oxlint/binding-darwin-arm64": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-arm64/-/binding-darwin-arm64-1.80.0.tgz",
-            "integrity": "sha512-BULDOyO3AhsmdWfQeIUCykDt3dd7XZBGLhp1eIh56skRv01O+cNjNPwXMIbeW1x4+pxcln5if72wcRgViVo7PA==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-arm64/-/binding-darwin-arm64-1.82.0.tgz",
+            "integrity": "sha512-dsopxqtY5ZdyT9uLHyGt1SyiLop6hi7hWI3PKpePodkRQOkLaCm+OE4fR9CAz9qdfjiFO8531tX/QDyP/psjFg==",
             "cpu": [
                 "arm64"
             ],
@@ -769,9 +769,9 @@
             }
         },
         "node_modules/@oxlint/binding-darwin-x64": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-x64/-/binding-darwin-x64-1.80.0.tgz",
-            "integrity": "sha512-YJ4JzLw7N5TDSQFlA0hAQGHvnDZgyypm1yunObVWcWiF9KM7eGCJKYKLgTC2Fi/57OdnBhbj4OkzPGdFQJ6HyA==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-x64/-/binding-darwin-x64-1.82.0.tgz",
+            "integrity": "sha512-94Lu0SgTClKColU66g1VDuigV3HkcbkJBnTtZjGYfE8UPugaWDgKrm2icjC6HJVUYler2OXaHP/X0TBy8+CowQ==",
             "cpu": [
                 "x64"
             ],
@@ -786,9 +786,9 @@
             }
         },
         "node_modules/@oxlint/binding-freebsd-x64": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-freebsd-x64/-/binding-freebsd-x64-1.80.0.tgz",
-            "integrity": "sha512-AYUIk5QnL0s8oWAYsREZwkRYy1SupJTXALo93J1TgzHywxQtdM99FecRMQ87MXEdPQ0j1TmEpeeq3fGNkpvMqg==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-freebsd-x64/-/binding-freebsd-x64-1.82.0.tgz",
+            "integrity": "sha512-hne/V06ewhh1i0w8+l7GDNROAGCGPmyFuOwiP7YTRu0JycyStJ4785dmF8xU5p0uUwt2emvIF9vc7Xjis+cJ0g==",
             "cpu": [
                 "x64"
             ],
@@ -803,9 +803,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm-gnueabihf": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.80.0.tgz",
-            "integrity": "sha512-9hBZVANupQ89W9dXyE0n8doCyaW5pDyGn3y6XlIMPZ+rIKuyqkr3SNUXmVJIhuvUq0NBU3RBiSXXE69l4XI6KA==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.82.0.tgz",
+            "integrity": "sha512-aWY2xtbZf1LneW9Qsv/n2Sp8gOu74JrlQzEtj4coHX2SHFrCfhmAumaU+sI/A5nr+yoTRTSmI/pL2s6ADlNSkw==",
             "cpu": [
                 "arm"
             ],
@@ -820,9 +820,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm-musleabihf": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-1.80.0.tgz",
-            "integrity": "sha512-SvS2uKqzY+pbfuvAHzH4338R6Zwo805GAwrIMVvK1KxoOWCIjZUdfzTCvilD7z6JK91v011+zYMryabhDo2AsQ==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-1.82.0.tgz",
+            "integrity": "sha512-Fe+TtXCXMh/5f7kWlZ2VAwsMumZWtraFlKVk1NJlL52/beGwfDE7ov+/8gVirHzWokzGu7X65hSPq0ucPDskWQ==",
             "cpu": [
                 "arm"
             ],
@@ -837,9 +837,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm64-gnu": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.80.0.tgz",
-            "integrity": "sha512-tCLadyqRVL3pQTRPNg7cjXKvcvS4fbyXeQHhKk5BTJ1oftQln5/yIIWbu/Xom/DX41zv2P9QGt6+D/TtQVtY3A==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.82.0.tgz",
+            "integrity": "sha512-6azCZ6OJudlvipNttXCCQcyeFfcJ/NvUZdSN1z8elo73kCHtyQC7WTiUcSjWYvJ1jaq9KDUyMAoAS/vNzhBomA==",
             "cpu": [
                 "arm64"
             ],
@@ -857,9 +857,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm64-musl": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.80.0.tgz",
-            "integrity": "sha512-XfpCNRlOPcLlJl4Bn/FUhjqlR6BVavEykERBf/MV7YA9VZDa5g5znVqYhyviMafcxS9Pe/i/kPvHNO0U6svEHQ==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.82.0.tgz",
+            "integrity": "sha512-PLEaSD8IAIIlwW4dwOd9YaxuxeOpwiXL4J24rcnE4iNtyM5j9Q9/3+gti08oXpx0u2ygNjRDx9xjWWpQonuJEw==",
             "cpu": [
                 "arm64"
             ],
@@ -877,9 +877,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-ppc64-gnu": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.80.0.tgz",
-            "integrity": "sha512-3I4yMwcFG9NeO8ioY6JBBuKsIm5GL/x7MATt1S4tVWaxPu5HcJ+XnLUbcVBTxG8q2Wu56HSj+NmXQiVYb1lp6A==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.82.0.tgz",
+            "integrity": "sha512-D94em/BwknNTn4vqxjHh5wb2oL566eFhArabqKIr0cNZMHOJuiraFp1A8tXpH05bbE5tqwEfLXTI0MWEGtn3Dw==",
             "cpu": [
                 "ppc64"
             ],
@@ -897,9 +897,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-riscv64-gnu": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-1.80.0.tgz",
-            "integrity": "sha512-E1wAKymkpe1/E8helzBKdm81OBOF+ezxRyXRMEuik3ZpWDER5CPOKZwF66RsdwW98uwZv8UTFremUQtC1CzdJA==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-1.82.0.tgz",
+            "integrity": "sha512-MOprxBaoYU2D4VgxXCl3ghydThWtx7Um1lL51kGYNeQ5Al7WzsH7/tqGdNtbLrIWnjq3bsm13+nz/gRIxjrOXw==",
             "cpu": [
                 "riscv64"
             ],
@@ -917,9 +917,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-riscv64-musl": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-1.80.0.tgz",
-            "integrity": "sha512-+gLRGD4sIo3+VA++iham5UxD9tKSoJ/VOrROCEXIcknrYtQg6iIQgvjN0cpiRF7N6UYC7pJbvHJlDnMge5LRpQ==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-1.82.0.tgz",
+            "integrity": "sha512-5h55QsfJ/luDXZzC20k6SNOY1Az+dCP9WvntKtcUWh2JhckAdwApY2ZusaBTwLENnReXU+A2fJtSrYvZJNKNPg==",
             "cpu": [
                 "riscv64"
             ],
@@ -937,9 +937,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-s390x-gnu": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.80.0.tgz",
-            "integrity": "sha512-aR0PrzHj9leW3NmzBAAP4EzdoBNoJcs9sjnIQPIwyRnBGYrRbXUIpEB5Q39AqK3PLY5JK5uEhDQDiUa1QSAstw==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.82.0.tgz",
+            "integrity": "sha512-IE8NJNLlHr0CaXyGJPGVn0eTkUyoj1I2UfA8x7I4PSOYKsQ/6btVC7Pywrj5onk0cMH25r6Z38SoN3AvE5Zuog==",
             "cpu": [
                 "s390x"
             ],
@@ -957,9 +957,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-x64-gnu": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.80.0.tgz",
-            "integrity": "sha512-vSVh5cSo3Xxs6ghBCcFJlpbkbENzDog1qXtoXLa/HC3aCrR4XO76GZbXmQoCPHnu99nQpdCeC3H9tdNICfDh7A==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.82.0.tgz",
+            "integrity": "sha512-XUUUxaBo9XKl+J1B9EmP1cTGQPddzeURvoGkfwh/94PGnbW+hBprDljneoI2M1jzC1bzrIV3ihc7iM9UXl8+tg==",
             "cpu": [
                 "x64"
             ],
@@ -977,9 +977,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-x64-musl": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-musl/-/binding-linux-x64-musl-1.80.0.tgz",
-            "integrity": "sha512-FfzBXpNQ8u7/ZI/p8bl73MeZ508Ax3hxWp3SiJpEFiC+BB9XcXy5FAZHTLKDPSzrUpxQZSZJAVdDmuJp/+HDBQ==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-musl/-/binding-linux-x64-musl-1.82.0.tgz",
+            "integrity": "sha512-SWLSFulX9TDuH6yvbPYp4+VNn6jkkIvvI+KiujDM5rWBRHEfkesCC/pCneIIUr6ovkxZ5fRtpi2v5Cz5FrMJZg==",
             "cpu": [
                 "x64"
             ],
@@ -997,9 +997,9 @@
             }
         },
         "node_modules/@oxlint/binding-openharmony-arm64": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-openharmony-arm64/-/binding-openharmony-arm64-1.80.0.tgz",
-            "integrity": "sha512-zMzbkumtmprCgRwoYNzcB3iC39fXdJIMLMU33KdCjEGLlJGOEt1+LwQ4LF8ndLzAEKVz4BR0y3V6Xrkk3Nm3yA==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-openharmony-arm64/-/binding-openharmony-arm64-1.82.0.tgz",
+            "integrity": "sha512-BQy35f6ZUdNr9a6c7B7orxQTcLjByGT2z3WAgmRovpRwmPYAaJ+NTplmMzhdjdJ4qSchfMNZy/Ukg+qRg6zseQ==",
             "cpu": [
                 "arm64"
             ],
@@ -1014,9 +1014,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-arm64-msvc": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.80.0.tgz",
-            "integrity": "sha512-ib6iRcrXsk4t1fm3iKcwksyWh1ZkZXC/2mEzakl0ai2+6HZunf1WWMZ/xP9EJAvw9g9K4UVTC3NF/+G2qLrbTQ==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.82.0.tgz",
+            "integrity": "sha512-V4QhSTg5gctZue8RJjsGi7NpQPThr/p1/HfmiMC5kfe1KFEup9SQRVub4A6kijQjdHfxj7bLL1KO3QO7/5bwMQ==",
             "cpu": [
                 "arm64"
             ],
@@ -1031,9 +1031,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-ia32-msvc": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-1.80.0.tgz",
-            "integrity": "sha512-xhRWBMpLxZvgKAH6+DJZmpP+W8Y8UdQOSU1JfxSWNXsaBaRGW77j+1hCuNHlzj7OH4SPN8fYd1q0o2qrDtoVyw==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-1.82.0.tgz",
+            "integrity": "sha512-TUSCLaKB2yktpFAJ/r3HAUYsaV/3DT7JS4iNKyoh3a9YNwD0UG7Ezh4D8m23654vQcU6P/RQrCAjRPKe4peP/A==",
             "cpu": [
                 "ia32"
             ],
@@ -1048,9 +1048,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-x64-msvc": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.80.0.tgz",
-            "integrity": "sha512-yAnO7lwBYQnz2pcfBPIGQQZWIX5zd5R/1aAKIF3oE+TVj7IhoHcROjOkz3sRDngzqhfPKfFaXqug5j5rE5dn6Q==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.82.0.tgz",
+            "integrity": "sha512-VTVoRIWJTb+wvUX8EYoPArfFH02whuR10goFXE/LHRRX33ajRrFgqbcONXZMiF4C5rnattfkm87HqYn8jb8hmQ==",
             "cpu": [
                 "x64"
             ],
@@ -2309,13 +2309,6 @@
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
@@ -2848,9 +2841,9 @@
             "license": "MIT"
         },
         "node_modules/@types/node": {
-            "version": "26.5.0",
-            "resolved": "https://registry.npmjs.org/@types/node/-/node-26.5.0.tgz",
-            "integrity": "sha512-dVSGpriSoCgz8WnDNTuSSuSv1PC/ALXihO4ulRZt7Md8k9mlbdin3lGOcDE8SnWOgf513ByWlXd7BK4azmyg/A==",
+            "version": "26.5.1",
+            "resolved": "https://registry.npmjs.org/@types/node/-/node-26.5.1.tgz",
+            "integrity": "sha512-CzNm2FezW4VR/LjG6yUdiEgLE/rAQ9Slj5gCu/C2VrdcW7I0ahNZ8DRbHT7zOZ6r3ONgd/bsQIeSaoDGrd1C6g==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -2858,9 +2851,9 @@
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
@@ -2868,13 +2861,13 @@
             }
         },
         "node_modules/@types/react-dom": {
-            "version": "19.2.7",
-            "resolved": "https://registry.npmjs.org/@types/react-dom/-/react-dom-19.2.7.tgz",
-            "integrity": "sha512-I8bPpDLcHBv1qiIiXDCy71Rt8eQDKJP0sMSWJphDdAcdqiJ1sGpZamavoEIRZmYzjia9LuEb2HlYdDpmoENpvQ==",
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
@@ -3242,34 +3235,17 @@
                 }
             }
         },
-        "node_modules/@vitest/expect": {
-            "version": "4.1.11",
-            "resolved": "https://registry.npmjs.org/@vitest/expect/-/expect-4.1.11.tgz",
-            "integrity": "sha512-VX2x5vNJXET47KAFzwERI+KRMtTTCSWTfSMKsW7JsUsXV4psq++e3DvZpuTDOpHcxytiDs6p2nhVb2tVDiiUYw==",
-            "dev": true,
-            "license": "MIT",
-            "dependencies": {
-                "@standard-schema/spec": "^1.1.0",
-                "@types/chai": "^5.2.2",
-                "@vitest/spy": "4.1.11",
-                "@vitest/utils": "4.1.11",
-                "chai": "^6.2.2",
-                "tinyrainbow": "^3.1.0"
-            },
-            "funding": {
-                "url": "https://opencollective.com/vitest"
-            }
-        },
         "node_modules/@vitest/mocker": {
-            "version": "4.1.11",
-            "resolved": "https://registry.npmjs.org/@vitest/mocker/-/mocker-4.1.11.tgz",
-            "integrity": "sha512-2XJVD55d1o5AZous5CCGKS74g/riOj9odEt2bQpCVZeblHyHdnMeFl4jl0XjU21stf4mbjUkew2eXQZt65g5CQ==",
+            "version": "5.0.0",
+            "resolved": "https://registry.npmjs.org/@vitest/mocker/-/mocker-5.0.0.tgz",
+            "integrity": "sha512-66PGTMIiVJP3t4a5yxU9qPtf7MdTBs8jmToMvy+HVflB3Yy13WJZTtPePdvU+wjRV02SKK5doLbSA6o9pwOmiA==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@vitest/spy": "4.1.11",
+                "@jridgewell/trace-mapping": "0.3.31",
+                "@vitest/spy": "5.0.0",
                 "estree-walker": "^3.0.3",
-                "magic-string": "^0.30.21"
+                "magic-string": "^1.2.3"
             },
             "funding": {
                 "url": "https://opencollective.com/vitest"
@@ -3287,70 +3263,22 @@
                 }
             }
         },
-        "node_modules/@vitest/pretty-format": {
-            "version": "4.1.11",
-            "resolved": "https://registry.npmjs.org/@vitest/pretty-format/-/pretty-format-4.1.11.tgz",
-            "integrity": "sha512-yiZzPbGTS9Sr/JpFl8zHrcIkAofNbFV6k21vIgQN/cY/oxZeXhJv5sc/MBJ5jFKWmWs+oJHw0UXLZjmf931+Vw==",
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
-            "version": "4.1.11",
-            "resolved": "https://registry.npmjs.org/@vitest/runner/-/runner-4.1.11.tgz",
-            "integrity": "sha512-LztvUgdwMNJMIkj3hQnnxiC2Xy1zNxq928W/xhjCLaNCzqTZOudjwbQf6v9IntZGPw132i2Lq2rgTRZHD3JHNw==",
-            "dev": true,
-            "license": "MIT",
-            "dependencies": {
-                "@vitest/utils": "4.1.11",
-                "pathe": "^2.0.3"
-            },
-            "funding": {
-                "url": "https://opencollective.com/vitest"
-            }
-        },
-        "node_modules/@vitest/snapshot": {
-            "version": "4.1.11",
-            "resolved": "https://registry.npmjs.org/@vitest/snapshot/-/snapshot-4.1.11.tgz",
-            "integrity": "sha512-pN7ikn1ON7h8ee4gIAp4AzyK+zBtJPzVbqOgu5LCEh4VaJVbPQcgYQYJIMGQPXVeJJq1fnfazis7a5pFNPahog==",
+        "node_modules/@vitest/mocker/node_modules/magic-string": {
+            "version": "1.3.1",
+            "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-1.3.1.tgz",
+            "integrity": "sha512-rm91zr2Ou+XueDTohjQQjdQEcYM6zVi8KVUCG8Ec3vHwUEKrhSdCNyfuIywkA6hcCAteIn0ZOtAHA6eGpiX+Pg==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@vitest/pretty-format": "4.1.11",
-                "@vitest/utils": "4.1.11",
-                "magic-string": "^0.30.21",
-                "pathe": "^2.0.3"
-            },
-            "funding": {
-                "url": "https://opencollective.com/vitest"
+                "@jridgewell/sourcemap-codec": "^1.6.0"
             }
         },
         "node_modules/@vitest/spy": {
-            "version": "4.1.11",
-            "resolved": "https://registry.npmjs.org/@vitest/spy/-/spy-4.1.11.tgz",
-            "integrity": "sha512-apNa/prQy2qCeywhnixOHPRCgGNhvg7T4Dapfl1GahLp/R+uhBm5cPyFoNVyqsNd2h1nJxL6BqqdIjiABL60YA==",
-            "dev": true,
-            "license": "MIT",
-            "funding": {
-                "url": "https://opencollective.com/vitest"
-            }
-        },
-        "node_modules/@vitest/utils": {
-            "version": "4.1.11",
-            "resolved": "https://registry.npmjs.org/@vitest/utils/-/utils-4.1.11.tgz",
-            "integrity": "sha512-zTCVGpyFsGWBhllOyKlTw/vnr6D9qxsfSDyfbyZmTyjHw5N/VuvzHpHoQjm2ZJzn4RJgx5w4r7V0er69CmLgPQ==",
+            "version": "5.0.0",
+            "resolved": "https://registry.npmjs.org/@vitest/spy/-/spy-5.0.0.tgz",
+            "integrity": "sha512-uy+luWBAPw9XfthoHi5AkfHUnuPYEESjl0p/r+meoBnU8bxg5GDQ3Ey8MjcJ6sqahkL4PFyrvfMJJBw7LbU06g==",
             "dev": true,
             "license": "MIT",
-            "dependencies": {
-                "@vitest/pretty-format": "4.1.11",
-                "convert-source-map": "^2.0.0",
-                "tinyrainbow": "^3.1.0"
-            },
             "funding": {
                 "url": "https://opencollective.com/vitest"
             }
@@ -3465,9 +3393,9 @@
             }
         },
         "node_modules/autoprefixer": {
-            "version": "10.5.5",
-            "resolved": "https://registry.npmjs.org/autoprefixer/-/autoprefixer-10.5.5.tgz",
-            "integrity": "sha512-uiRYvQYe/nNSzBJ7OUnd2/TZVsAdob3blml44teEpee9Cc1f4rGZFewO+JT3Wo8mgFOSzNqes4FHZn/Qz8WOuw==",
+            "version": "10.5.6",
+            "resolved": "https://registry.npmjs.org/autoprefixer/-/autoprefixer-10.5.6.tgz",
+            "integrity": "sha512-HiH4oYNc5+DQEx/b8FPfMj+WHH/WWUBmbN5r1Uf/ixtfyFkk+wGIlfJT/RD5eAyzlwkeYRtZUCI8qrEi26pl2g==",
             "dev": true,
             "funding": [
                 {
@@ -3508,9 +3436,9 @@
             "license": "MIT"
         },
         "node_modules/baseline-browser-mapping": {
-            "version": "2.11.21",
-            "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.21.tgz",
-            "integrity": "sha512-uh8vpY/1/YyFkunIDFH/12p7/7VdPKA1hejMVEbdkEaWnUz0Hesvx5EbiU6XxjyHZIOju+ZMbQJkRh+es3/spQ==",
+            "version": "2.11.22",
+            "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.22.tgz",
+            "integrity": "sha512-pWc4w51fBFd7mav43/zKRC+RI6f4yfzQoVlfvE8dECePyfkn1bzLp01Fj0QACcyCZyFhiEMyD2qScfKRWgWibA==",
             "dev": true,
             "license": "Apache-2.0",
             "bin": {
@@ -3752,13 +3680,6 @@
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
@@ -3938,9 +3859,9 @@
             }
         },
         "node_modules/electron-to-chromium": {
-            "version": "1.5.425",
-            "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.425.tgz",
-            "integrity": "sha512-QvPtl41EUOnuT1HBvMKgxXRIaHNcagBPs50u7VULzhZXaGfqTbZyE16LQsctZ/RQHlGu+FOWeDTR4mY6YbeF1g==",
+            "version": "1.5.427",
+            "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.427.tgz",
+            "integrity": "sha512-n14zb3FdsChZ2BNobqNHAJMcP3ifFv4paox2LvCrfVAQcqGiSURgbJl+PfMpHVCNFkStnNc+RRVtPBTVW5PDgw==",
             "dev": true,
             "license": "ISC"
         },
@@ -4686,9 +4607,9 @@
             }
         },
         "node_modules/lucide-react": {
-            "version": "1.43.0",
-            "resolved": "https://registry.npmjs.org/lucide-react/-/lucide-react-1.43.0.tgz",
-            "integrity": "sha512-ubtnda1fVK5ky0PNEpOmB0wiwhpZUyJiol4K14KCm+QKvuCkfUu54Et/rIjyupJpwiJ5Hg+BLQE86/GEsS+IgQ==",
+            "version": "1.45.0",
+            "resolved": "https://registry.npmjs.org/lucide-react/-/lucide-react-1.45.0.tgz",
+            "integrity": "sha512-yH1ubCAduho9UR7oJhRXIQXogksRILBiTuZC4/bQIGeB9JOkxMlSuEHyyZpo1Z3S0yWJO2KTSUZbjiNvVxeOUw==",
             "license": "ISC",
             "peerDependencies": {
                 "react": "^16.5.1 || ^17.0.0 || ^18.0.0 || ^19.0.0"
@@ -4766,9 +4687,9 @@
             "license": "MIT"
         },
         "node_modules/nanoid": {
-            "version": "3.3.18",
-            "resolved": "https://registry.npmjs.org/nanoid/-/nanoid-3.3.18.tgz",
-            "integrity": "sha512-DTg4MJbGMWkfi6VZFdNt2/caMbQy4Ou+Op/hJQvGEWcnVfoA1QA+xzRKAzw9jD6+GVOOeYr/mIcuDSdug6F6+w==",
+            "version": "3.3.19",
+            "resolved": "https://registry.npmjs.org/nanoid/-/nanoid-3.3.19.tgz",
+            "integrity": "sha512-Y2tUNy4ouw6tq5oDSKeQYGOyhkUBhNOcGV/02KC+6kd9eDGqdZd++mjMiIDilrBYvjEnCYvVtsuHCuP+okSfug==",
             "funding": [
                 {
                     "type": "github",
@@ -5006,9 +4927,9 @@
             "license": "MIT"
         },
         "node_modules/oxlint": {
-            "version": "1.80.0",
-            "resolved": "https://registry.npmjs.org/oxlint/-/oxlint-1.80.0.tgz",
-            "integrity": "sha512-5nTiSps4qdbCWLbxzuO00alHkEO2exR9YMN/ig6QXWrLsYSG0KaObOAM+l6oU2LcKPWoSAGYbkZIGEu1ViiWKA==",
+            "version": "1.82.0",
+            "resolved": "https://registry.npmjs.org/oxlint/-/oxlint-1.82.0.tgz",
+            "integrity": "sha512-+iFM1BGw1ntYJt3QngbJmjbrGxPaKMUADOXOijpWGnYcBPq8YZnQftSS1C+pVcDYy9YxqDVJKQqQkTazTQMboQ==",
             "dev": true,
             "license": "MIT",
             "bin": {
@@ -5018,28 +4939,28 @@
                 "node": "^20.19.0 || >=22.12.0"
             },
             "funding": {
-                "url": "https://github.com/sponsors/Boshen"
+                "url": "https://github.com/sponsors/oxc-project"
             },
             "optionalDependencies": {
-                "@oxlint/binding-android-arm-eabi": "1.80.0",
-                "@oxlint/binding-android-arm64": "1.80.0",
-                "@oxlint/binding-darwin-arm64": "1.80.0",
-                "@oxlint/binding-darwin-x64": "1.80.0",
-                "@oxlint/binding-freebsd-x64": "1.80.0",
-                "@oxlint/binding-linux-arm-gnueabihf": "1.80.0",
-                "@oxlint/binding-linux-arm-musleabihf": "1.80.0",
-                "@oxlint/binding-linux-arm64-gnu": "1.80.0",
-                "@oxlint/binding-linux-arm64-musl": "1.80.0",
-                "@oxlint/binding-linux-ppc64-gnu": "1.80.0",
-                "@oxlint/binding-linux-riscv64-gnu": "1.80.0",
-                "@oxlint/binding-linux-riscv64-musl": "1.80.0",
-                "@oxlint/binding-linux-s390x-gnu": "1.80.0",
-                "@oxlint/binding-linux-x64-gnu": "1.80.0",
-                "@oxlint/binding-linux-x64-musl": "1.80.0",
-                "@oxlint/binding-openharmony-arm64": "1.80.0",
-                "@oxlint/binding-win32-arm64-msvc": "1.80.0",
-                "@oxlint/binding-win32-ia32-msvc": "1.80.0",
-                "@oxlint/binding-win32-x64-msvc": "1.80.0"
+                "@oxlint/binding-android-arm-eabi": "1.82.0",
+                "@oxlint/binding-android-arm64": "1.82.0",
+                "@oxlint/binding-darwin-arm64": "1.82.0",
+                "@oxlint/binding-darwin-x64": "1.82.0",
+                "@oxlint/binding-freebsd-x64": "1.82.0",
+                "@oxlint/binding-linux-arm-gnueabihf": "1.82.0",
+                "@oxlint/binding-linux-arm-musleabihf": "1.82.0",
+                "@oxlint/binding-linux-arm64-gnu": "1.82.0",
+                "@oxlint/binding-linux-arm64-musl": "1.82.0",
+                "@oxlint/binding-linux-ppc64-gnu": "1.82.0",
+                "@oxlint/binding-linux-riscv64-gnu": "1.82.0",
+                "@oxlint/binding-linux-riscv64-musl": "1.82.0",
+                "@oxlint/binding-linux-s390x-gnu": "1.82.0",
+                "@oxlint/binding-linux-x64-gnu": "1.82.0",
+                "@oxlint/binding-linux-x64-musl": "1.82.0",
+                "@oxlint/binding-openharmony-arm64": "1.82.0",
+                "@oxlint/binding-win32-arm64-msvc": "1.82.0",
+                "@oxlint/binding-win32-ia32-msvc": "1.82.0",
+                "@oxlint/binding-win32-x64-msvc": "1.82.0"
             },
             "peerDependencies": {
                 "oxlint-tsgolint": ">=7.0.2001",
@@ -5164,9 +5085,9 @@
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
@@ -5183,7 +5104,7 @@
             ],
             "license": "MIT",
             "dependencies": {
-                "nanoid": "^3.3.17",
+                "nanoid": "^3.3.18",
                 "picocolors": "^1.1.1",
                 "source-map-js": "^1.2.1"
             },
@@ -5329,9 +5250,9 @@
             }
         },
         "node_modules/react": {
-            "version": "19.2.8",
-            "resolved": "https://registry.npmjs.org/react/-/react-19.2.8.tgz",
-            "integrity": "sha512-PWaYA1L/q9u2u7xYQi+Y3L3Yfnie7XyLeaJICV1MGD6LprsBxcAqGjYyr0eY3p+QdsA+x/Irkt4Qif8D63+Sbw==",
+            "version": "19.3.0",
+            "resolved": "https://registry.npmjs.org/react/-/react-19.3.0.tgz",
+            "integrity": "sha512-E8LUcbtBWt20bbl2YoHfx4ZDBdxVTfOKtCZn9cDSJ4l6/nuoApcpIBcj47t2wZoVX8g2ZHuMHbiShgCR1T5Sog==",
             "license": "MIT",
             "engines": {
                 "node": ">=0.10.0"
@@ -5364,21 +5285,21 @@
             }
         },
         "node_modules/react-dom": {
-            "version": "19.2.8",
-            "resolved": "https://registry.npmjs.org/react-dom/-/react-dom-19.2.8.tgz",
-            "integrity": "sha512-rVprimfGBG3DR+Tq0IQG2DT5PxKth1WIGDmj5yPmlzr4YBe7uyE+Du4oVqTDXZSHGGGXRtTJEGSSePyQCMBglQ==",
+            "version": "19.3.0",
+            "resolved": "https://registry.npmjs.org/react-dom/-/react-dom-19.3.0.tgz",
+            "integrity": "sha512-JDk8dgif51OjFoDE70+OT9ICyYr+69HlmihNwp1+Nsfbna3t5sIiCa9ZJktDmQ4/1b/rn26hIAR2uYXDMr5r0Q==",
             "license": "MIT",
             "dependencies": {
-                "scheduler": "^0.27.0"
+                "scheduler": "^0.28.0"
             },
             "peerDependencies": {
-                "react": "^19.2.8"
+                "react": "^19.3.0"
             }
         },
         "node_modules/react-hook-form": {
-            "version": "7.87.0",
-            "resolved": "https://registry.npmjs.org/react-hook-form/-/react-hook-form-7.87.0.tgz",
-            "integrity": "sha512-zhFzWvLxNHH+8839OnZcUxgMZw88ah2jZWDWvKWgF3Tpbnd0vKL+dlcuU3nZVWESZQjd81EW8K+wU+cYfYAc0w==",
+            "version": "7.88.0",
+            "resolved": "https://registry.npmjs.org/react-hook-form/-/react-hook-form-7.88.0.tgz",
+            "integrity": "sha512-QRaLOWhX93YCnMiRfnOFRSwWXZNt8qhm2JTZwypoDvKpSffTJHmpzMXt8U6PV5UThvL3IiiLDUWe2nHMtz6Mmw==",
             "license": "MIT",
             "engines": {
                 "node": ">=18.0.0"
@@ -5634,9 +5555,9 @@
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
@@ -5980,16 +5901,19 @@
             }
         },
         "node_modules/tinybench": {
-            "version": "2.9.0",
-            "resolved": "https://registry.npmjs.org/tinybench/-/tinybench-2.9.0.tgz",
-            "integrity": "sha512-0+DUvqWMValLmha6lr4kD8iAMK1HzV0/aKnCtWb9v9641TnP/MFb7Pc2bxoxQjTXAErryXVgUOfv2YqNllqGeg==",
+            "version": "6.1.4",
+            "resolved": "https://registry.npmjs.org/tinybench/-/tinybench-6.1.4.tgz",
+            "integrity": "sha512-9APumHG7r4yOk4X4WlkmE71aZcv1gvin1czO3OQ1U9iJcFA5Ja/ygyb0vPOVHTthFozUYs8CLoLUlM8grb2lTQ==",
             "dev": true,
-            "license": "MIT"
+            "license": "MIT",
+            "engines": {
+                "node": ">=20.0.0"
+            }
         },
         "node_modules/tinyexec": {
-            "version": "1.3.1",
-            "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.3.1.tgz",
-            "integrity": "sha512-GCvB3aoys96IuDFBMcTB46JOR6mdMtAToqwiW8JlWhsoh1mhHi/xn9ss/Dg7N555GiJyEt2qzoG/NHCwM6h1EA==",
+            "version": "1.3.0",
+            "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.3.0.tgz",
+            "integrity": "sha512-QKAl9m8gWWGHV8jZcPeym6j+XULi6tOf1mT83WYJ4Lk2ytW/uwAWkrP0uFsdoYMdueVJ0qs26wZ+23xeB4ibNQ==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -6013,16 +5937,6 @@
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
             "version": "7.4.12",
             "resolved": "https://registry.npmjs.org/tldts/-/tldts-7.4.12.tgz",
@@ -6144,9 +6058,9 @@
             "license": "MIT"
         },
         "node_modules/update-browserslist-db": {
-            "version": "1.3.2",
-            "resolved": "https://registry.npmjs.org/update-browserslist-db/-/update-browserslist-db-1.3.2.tgz",
-            "integrity": "sha512-UQ+MSxlhRm1bzjhU+DcuXfjFO1FzNtqhK5+9Yvlp90ItDLk5vT932A0rFu619nf7RVS+Y/VeaUW1jaRDqZ8VJw==",
+            "version": "1.3.3",
+            "resolved": "https://registry.npmjs.org/update-browserslist-db/-/update-browserslist-db-1.3.3.tgz",
+            "integrity": "sha512-pJ2sYawQS0R/WI928Gj5GlPhTGzbMelq0+4INtSYNDV9ErKJcX6xjGWkoG/VnB3dpUm00zALaqkrUD77pO5TDQ==",
             "dev": true,
             "funding": [
                 {
@@ -6218,9 +6132,9 @@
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
@@ -6240,16 +6154,16 @@
             }
         },
         "node_modules/vite": {
-            "version": "8.2.2",
-            "resolved": "https://registry.npmjs.org/vite/-/vite-8.2.2.tgz",
-            "integrity": "sha512-cFKLV/PRgAUlIRm5WjMjJ86jrftzpqcgH+Us+DS8mI3CDNiH30Whrz8uHL3+MOLPAgqbMBAqWdAHAphOAM+z/Q==",
+            "version": "8.3.0",
+            "resolved": "https://registry.npmjs.org/vite/-/vite-8.3.0.tgz",
+            "integrity": "sha512-lhZBVvEHefgE+HQZC9O7EBJgCU/nVzFNl7vkS4RE0APtWLP02/8QVIkQtzBxPquh7lq5/78NHipTj7ODQ6XuyQ==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
                 "lightningcss": "^1.33.0",
-                "picomatch": "^4.0.5",
-                "postcss": "^8.5.26",
-                "rolldown": "~1.2.4",
+                "picomatch": "^4.0.7",
+                "postcss": "^8.5.28",
+                "rolldown": "~1.2.6",
                 "tinyglobby": "^0.2.17"
             },
             "bin": {
@@ -6266,7 +6180,7 @@
             },
             "peerDependencies": {
                 "@types/node": "^20.19.0 || >=22.12.0",
-                "@vitejs/devtools": "^0.4.0 || ^0.5.0",
+                "@vitejs/devtools": "^0.7.1",
                 "esbuild": "^0.27.0 || ^0.28.0",
                 "jiti": ">=1.21.0",
                 "less": "^4.0.0",
@@ -6591,38 +6505,31 @@
             }
         },
         "node_modules/vitest": {
-            "version": "4.1.11",
-            "resolved": "https://registry.npmjs.org/vitest/-/vitest-4.1.11.tgz",
-            "integrity": "sha512-fhACrNXUidIbGSBr5FlbuBkO7VWC1ZyLl0DO4CU2DrQoAPxX84Ysxs+HeGQpii5lZWV1Q4gBZTTu49mF+A6Edw==",
+            "version": "5.0.0",
+            "resolved": "https://registry.npmjs.org/vitest/-/vitest-5.0.0.tgz",
+            "integrity": "sha512-gpsMNoRhMjMktVxPtstOH4/PJuPyovVaMDr4oDilXaGH1EcqM2OE96SoHT2VIQ6fTGtTjqmHDrEu2X9RQiXf8Q==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@vitest/expect": "4.1.11",
-                "@vitest/mocker": "4.1.11",
-                "@vitest/pretty-format": "4.1.11",
-                "@vitest/runner": "4.1.11",
-                "@vitest/snapshot": "4.1.11",
-                "@vitest/spy": "4.1.11",
-                "@vitest/utils": "4.1.11",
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
+                "@types/chai": "^5.2.2",
+                "@vitest/mocker": "5.0.0",
+                "chai": "^6.2.2",
+                "es-module-lexer": "^2.3.2",
+                "expect-type": "^1.4.0",
+                "magic-string": "^1.2.3",
+                "obug": "^2.1.4",
+                "picomatch": "^4.0.7",
+                "std-env": "^4.2.0",
+                "tinybench": "6.1.4",
+                "tinyexec": "1.3.0",
+                "tinyglobby": "^0.2.17",
                 "why-is-node-running": "^2.3.0"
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
@@ -6630,16 +6537,16 @@
             "peerDependencies": {
                 "@edge-runtime/vm": "*",
                 "@opentelemetry/api": "^1.9.0",
-                "@types/node": "^20.0.0 || ^22.0.0 || >=24.0.0",
-                "@vitest/browser-playwright": "4.1.11",
-                "@vitest/browser-preview": "4.1.11",
-                "@vitest/browser-webdriverio": "4.1.11",
-                "@vitest/coverage-istanbul": "4.1.11",
-                "@vitest/coverage-v8": "4.1.11",
-                "@vitest/ui": "4.1.11",
+                "@types/node": "^22.0.0 || >=24.0.0",
+                "@vitest/browser-playwright": "5.0.0",
+                "@vitest/browser-preview": "5.0.0",
+                "@vitest/browser-webdriverio": "^5.0.0-beta.5 || >=5.0.0",
+                "@vitest/coverage-istanbul": "5.0.0",
+                "@vitest/coverage-v8": "5.0.0",
+                "@vitest/ui": "5.0.0",
                 "happy-dom": "*",
                 "jsdom": "*",
-                "vite": "^6.0.0 || ^7.0.0 || ^8.0.0"
+                "vite": "^6.4.0 || ^7.0.0 || ^8.0.0"
             },
             "peerDependenciesMeta": {
                 "@edge-runtime/vm": {
@@ -6680,6 +6587,16 @@
                 }
             }
         },
+        "node_modules/vitest/node_modules/magic-string": {
+            "version": "1.3.1",
+            "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-1.3.1.tgz",
+            "integrity": "sha512-rm91zr2Ou+XueDTohjQQjdQEcYM6zVi8KVUCG8Ec3vHwUEKrhSdCNyfuIywkA6hcCAteIn0ZOtAHA6eGpiX+Pg==",
+            "dev": true,
+            "license": "MIT",
+            "dependencies": {
+                "@jridgewell/sourcemap-codec": "^1.6.0"
+            }
+        },
         "node_modules/w3c-xmlserializer": {
             "version": "5.0.0",
             "resolved": "https://registry.npmjs.org/w3c-xmlserializer/-/w3c-xmlserializer-5.0.0.tgz",
@@ -6714,9 +6631,9 @@
             }
         },
         "node_modules/whatwg-url": {
-            "version": "17.1.0",
-            "resolved": "https://registry.npmjs.org/whatwg-url/-/whatwg-url-17.1.0.tgz",
-            "integrity": "sha512-3GeworPmc2ZfEEHP7lEbUfBX/L75wdEsi0rLNhXcXxnoN5jyq0SL5gCy06SGW2cyTIZdTvWIDQNQoza++vKeaw==",
+            "version": "17.1.1",
+            "resolved": "https://registry.npmjs.org/whatwg-url/-/whatwg-url-17.1.1.tgz",
+            "integrity": "sha512-ohjk1mdUebJVadRt3bAhQhx8lSnISq+GDttK79LFl8EHQkAPvzwctoasC4hs8tBt6kLAncBWWyq1N52qEfKvDw==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -6807,9 +6724,9 @@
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
@@ -6898,9 +6815,9 @@
             }
         },
         "node_modules/zod": {
-            "version": "4.5.4",
-            "resolved": "https://registry.npmjs.org/zod/-/zod-4.5.4.tgz",
-            "integrity": "sha512-sC95tT5iHHH9gtpj6A81kh+NEaRAUFN+qlUPDUbRfOMvNf5QCBqsb3WgvnpVtK5Y+4UfA6KqufotuTvMGiTlsA==",
+            "version": "4.6.2",
+            "resolved": "https://registry.npmjs.org/zod/-/zod-4.6.2.tgz",
+            "integrity": "sha512-lh5RCAGFa1Cm2hjtNwLQhSs/AsqdWnTQaBER9fEwN/88pSh7KOtJavtBx/0VlkN/uFd61SwYmljLMDAsHlvzBQ==",
             "license": "MIT",
             "funding": {
                 "url": "https://github.com/sponsors/colinhacks"
diff --git a/pkgs/by-name/ne/nezha-theme-admin/package.nix b/pkgs/by-name/ne/nezha-theme-admin/package.nix
index 99c323ad88fb..83113e605be4 100644
--- a/pkgs/by-name/ne/nezha-theme-admin/package.nix
+++ b/pkgs/by-name/ne/nezha-theme-admin/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "nezha-theme-admin";
-  version = "2.3.5";
+  version = "2.3.6";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "admin-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Jrj+qMd4aRnXm27ILEVI/FkVTNLTnlD29nO1TcA0q0c=";
+    hash = "sha256-GlDL7KTznLEzvr8iXCEL8VVk7332VQAjf3bg+KfEDXM=";
   };
 
   # TODO: Remove after upstream fixes resolved missing.
@@ -20,7 +20,7 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-d5hi9+3vyroJc6anVwUDvutk5QKnesw6qnSSQd58yMQ=";
+  npmDepsHash = "sha256-Eoc/zsVyMCVbCr+VNUPyLwoVLEy6BK+N1Vd07phHjb4=";
   npmPackFlags = [ "--ignore-scripts" ];
   npmBuildScript = "build-ignore-error";
 
