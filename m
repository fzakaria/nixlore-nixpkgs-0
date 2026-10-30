From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nezha-theme-admin: 2.4.0 -> 2.6.1
Date: Fri, 30 Oct 2026 20:08:27 +0000
Message-ID: <581115.patch.fdca88bd0a76@nixpkgs.nixlore.dev>
In-Reply-To: <581115@nixpkgs.nixlore.dev>
References: <581115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581115/commits/fdca88bd0a7639645a29ea9c47ead824cb372196
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d910fde176ea4a5df7048f9f200f5e47a62853a)
---
 .../ne/nezha-theme-admin/package-lock.json    | 394 +++++++++---------
 pkgs/by-name/ne/nezha-theme-admin/package.nix |   9 +-
 pkgs/by-name/ne/nezha-theme-admin/update.sh   |   2 +-
 3 files changed, 194 insertions(+), 211 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-theme-admin/package-lock.json b/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
index 895a55e9f4da..a9e243d9beaf 100644
--- a/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
+++ b/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
@@ -8,7 +8,7 @@
             "name": "admin-frontend",
             "version": "0.0.0",
             "dependencies": {
-                "@hookform/resolvers": "^5.9.1",
+                "@hookform/resolvers": "^6.0.0",
                 "@radix-ui/react-alert-dialog": "^1.2.1",
                 "@radix-ui/react-avatar": "^1.3.1",
                 "@radix-ui/react-checkbox": "^1.4.1",
@@ -34,19 +34,19 @@
                 "cmdk": "^1.1.1",
                 "copy-to-clipboard": "^4.0.2",
                 "date-fns": "^4.4.0",
-                "framer-motion": "^14.2.0",
-                "i18next": "^26.4.4",
+                "framer-motion": "^14.4.0",
+                "i18next": "^26.5.3",
                 "i18next-browser-languagedetector": "^8.2.1",
                 "jotai-zustand": "^0.6.0",
-                "lucide-react": "^1.56.0",
+                "lucide-react": "^1.60.0",
                 "luxon": "^3.7.2",
                 "next-themes": "^0.4.6",
                 "prettier-plugin-tailwindcss": "^0.8.1",
-                "react": "^19.3.0",
+                "react": "^19.3.1",
                 "react-day-picker": "^10.0.2",
-                "react-dom": "^19.3.0",
+                "react-dom": "^19.3.1",
                 "react-hook-form": "^7.90.0",
-                "react-i18next": "^17.0.16",
+                "react-i18next": "^17.1.0",
                 "react-router-dom": "^7.18.4",
                 "react-virtuoso": "^4.18.19",
                 "simple-icons": "^16.35.0",
@@ -59,7 +59,7 @@
                 "zustand": "^5.0.15"
             },
             "devDependencies": {
-                "@playwright/test": "^1.64.0",
+                "@playwright/test": "^1.64.1",
                 "@testing-library/dom": "^10.4.2",
                 "@testing-library/react": "^16.3.3",
                 "@types/node": "^26.6.5",
@@ -67,14 +67,14 @@
                 "@types/react-dom": "^19.3.0",
                 "@vitejs/plugin-react": "^6.1.2",
                 "autoprefixer": "^10.6.1",
-                "jsdom": "^30.1.2",
-                "oxlint": "1.88.0",
-                "postcss": "8.5.30",
+                "jsdom": "^30.1.3",
+                "oxlint": "1.89.0",
+                "postcss": "8.5.31",
                 "swagger-typescript-api": "^13.13.0",
                 "tailwindcss": "4.3.3",
                 "typescript": "~7.0.2",
                 "vite": "^8.3.4",
-                "vitest": "^5.0.4"
+                "vitest": "^5.0.5"
             }
         },
         "node_modules/@alloc/quick-lru": {
@@ -142,9 +142,9 @@
             }
         },
         "node_modules/@asamuzakjp/css-color": {
-            "version": "7.1.7",
-            "resolved": "https://registry.npmjs.org/@asamuzakjp/css-color/-/css-color-7.1.7.tgz",
-            "integrity": "sha512-Q7ioeear07HwixdIitIn9KS1LZi97CEDFCSjPNm9v+y8KNbsu9q4Lrd4zUQW4faED+E7qxvfeVnbNRW46wFKuw==",
+            "version": "7.1.9",
+            "resolved": "https://registry.npmjs.org/@asamuzakjp/css-color/-/css-color-7.1.9.tgz",
+            "integrity": "sha512-vZ6JQVq8Ivgz6b/IBlAf90wZviXdluY13cQOPO+nJHbmXwGrPl2GcpqUY7a55/8ZVdfONXpCFMpRijOBCHNlcQ==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -159,9 +159,9 @@
             }
         },
         "node_modules/@asamuzakjp/dom-selector": {
-            "version": "10.0.4",
-            "resolved": "https://registry.npmjs.org/@asamuzakjp/dom-selector/-/dom-selector-10.0.4.tgz",
-            "integrity": "sha512-A6f1nKy99I6tyoK82U6kBHvQQZmdHmTmPzJYPY/0eaOW0r8/qPmEOwjGHs+hL/vCgOwQTupu4LT1XtXNUuDruA==",
+            "version": "10.0.5",
+            "resolved": "https://registry.npmjs.org/@asamuzakjp/dom-selector/-/dom-selector-10.0.5.tgz",
+            "integrity": "sha512-EgmJ7oEaGQECTn3H3wmnQpEy4hKY66VvM7VQndwPIQob3p877BgbyOUE3EX0LgXQCciF2H8KMdR+RznqjMNOLw==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -214,9 +214,9 @@
             }
         },
         "node_modules/@babel/helper-string-parser": {
-            "version": "7.29.7",
-            "resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.29.7.tgz",
-            "integrity": "sha512-Pb5ijPrZ89GDH8223L4UP8i6QApWxs04RbPQJTeWDV0/keR2E36MeKnyr6LYmUUvqRRI+Iv87SuF1W6ErINzYw==",
+            "version": "7.29.11",
+            "resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.29.11.tgz",
+            "integrity": "sha512-snZbO7MEDOof+hvNa97EjEY7qD7h2kwvQr5AJC3ZhQudKW5dnej6k3kP9NQV88hJwaS8vDqRLFo9rivLEhle2g==",
             "license": "MIT",
             "engines": {
                 "node": ">=6.9.0"
@@ -232,12 +232,12 @@
             }
         },
         "node_modules/@babel/parser": {
-            "version": "7.29.9",
-            "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.9.tgz",
-            "integrity": "sha512-CjXrNHTnvqBVqHgdBysY3vk2T8tpJHb5/RMeHJBTyVa9xgugCB0CJTx/3oO8RV2QRQP391RWpB7D6hLjm8V9uA==",
+            "version": "7.29.11",
+            "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.11.tgz",
+            "integrity": "sha512-OZ6+oaK7GMyg3IfCpj8JOmn8n+w2rJbDT0LLfVDTLb1ZFeKDh3AiNELgCMUw175IJHSkLl74hG0M0VLsvx+gag==",
             "license": "MIT",
             "dependencies": {
-                "@babel/types": "^7.29.8"
+                "@babel/types": "^7.29.11"
             },
             "bin": {
                 "parser": "bin/babel-parser.js"
@@ -288,12 +288,12 @@
             }
         },
         "node_modules/@babel/types": {
-            "version": "7.29.8",
-            "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.29.8.tgz",
-            "integrity": "sha512-Vj1jF3cPfxg7OAfoI7QnVKLoILlm2JF9pnVHrX8qx7AHMiYWT+NDAA7jChlNgRS4WTLc/fD1lXLmPixluj+3Gg==",
+            "version": "7.29.11",
+            "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.29.11.tgz",
+            "integrity": "sha512-WCsemW40Cpc6gouC1SrY6PBaZ+oLRlEVY9XBvZBI7il/HyUrb2nJ505wE1MHEFyDZNnrWDEuy4jL50WVHfTTSQ==",
             "license": "MIT",
             "dependencies": {
-                "@babel/helper-string-parser": "^7.29.7",
+                "@babel/helper-string-parser": "^7.29.11",
                 "@babel/helper-validator-identifier": "^7.29.7"
             },
             "engines": {
@@ -553,9 +553,9 @@
             "license": "MIT"
         },
         "node_modules/@hookform/resolvers": {
-            "version": "5.9.2",
-            "resolved": "https://registry.npmjs.org/@hookform/resolvers/-/resolvers-5.9.2.tgz",
-            "integrity": "sha512-RtjTnZqsC38s4NKp2XO3fD8IA5uyN4tB7McQ5C6uiMPcV+WWO8F+wVa3e+BXUpH2ScgxghAlwFRMVqjT9WChAQ==",
+            "version": "6.0.0",
+            "resolved": "https://registry.npmjs.org/@hookform/resolvers/-/resolvers-6.0.0.tgz",
+            "integrity": "sha512-6iBzQnB+YwAveVc8HUi6QYLITn5X+xNKRMFIcNXHZlvp2aTI7yWbj4n/JodXxirMCcBc4VCjb2aYAJh4x07mVw==",
             "license": "MIT",
             "dependencies": {
                 "@standard-schema/utils": "^0.3.0"
@@ -573,7 +573,7 @@
                 "class-transformer": ">=0.4.0",
                 "class-validator": ">=0.12.0",
                 "computed-types": "^1.0.0",
-                "effect": "^3.10.3",
+                "effect": "^4.0.0",
                 "fluentvalidation-ts": "^3.0.0",
                 "fp-ts": "^2.7.0",
                 "io-ts": "^2.0.0",
@@ -718,9 +718,9 @@
             }
         },
         "node_modules/@oxlint/binding-android-arm-eabi": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm-eabi/-/binding-android-arm-eabi-1.88.0.tgz",
-            "integrity": "sha512-k6Fgkf86ubfeH4GvqYsRolfuVAp0pfYVZvifSlXNHPdMaWUOfxUrmLEeDD7hF6U2oJuhsVxhSWq86/xCJ+9MmA==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm-eabi/-/binding-android-arm-eabi-1.89.0.tgz",
+            "integrity": "sha512-Pflpba5F3gRAQ12sWglRxvWTHEdAusNDvmi4Y5N1T5SY1AGkM7AixOnET8qkrnLJ/F32qAlNokO6eCknT8tmnw==",
             "cpu": [
                 "arm"
             ],
@@ -735,9 +735,9 @@
             }
         },
         "node_modules/@oxlint/binding-android-arm64": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm64/-/binding-android-arm64-1.88.0.tgz",
-            "integrity": "sha512-AsIyhl9o1ejwtac7NMbhKpMdSml6NWR0ljKjZERxC8OHYDAW8o/Om9n1QHVLi4VCEUo42Zte2/Op9kyoGpJZMg==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm64/-/binding-android-arm64-1.89.0.tgz",
+            "integrity": "sha512-dYmyD1x7LaPlb79vZWUcpTShk8dI9z1I+IubtqrBxWNJaDhQdPHwcsvg7q5StTU4xWyd9AwPfLaTYFZY8NZgtQ==",
             "cpu": [
                 "arm64"
             ],
@@ -752,9 +752,9 @@
             }
         },
         "node_modules/@oxlint/binding-darwin-arm64": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-arm64/-/binding-darwin-arm64-1.88.0.tgz",
-            "integrity": "sha512-qgBjB7eEKcCB4RqjXGuoSZq74g0wD09fWFJ+HWcCJcKaga8TeUHtb+BY0SsxdleSLBgx4RZ7qmgo0EzqEq7JoQ==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-arm64/-/binding-darwin-arm64-1.89.0.tgz",
+            "integrity": "sha512-Z/oxOPiIqiS7fItRdxaaOEC+6GD3OpGi0IxoR0dMefzQHolsKLzScw2DNcu/5gUPok3tv+G9mslvYB5bo3i0qg==",
             "cpu": [
                 "arm64"
             ],
@@ -769,9 +769,9 @@
             }
         },
         "node_modules/@oxlint/binding-darwin-x64": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-x64/-/binding-darwin-x64-1.88.0.tgz",
-            "integrity": "sha512-sCz3X5Mw/xdzEzn4fsCt1Iq8NKJnGNfhR+b9B5k+4DysYAHsmIhYoocnBPiQ9kvY3+pUun2A0Z8Vtun/Nv6YoQ==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-x64/-/binding-darwin-x64-1.89.0.tgz",
+            "integrity": "sha512-eAjTkHSjAxrdCPJxO6y5sPQL5pYLKb2kvxZz9UU7tXnOZk9I/HLtkvx9S7GHY883k+AmL/eC7mqFt+w7WCwk0w==",
             "cpu": [
                 "x64"
             ],
@@ -786,9 +786,9 @@
             }
         },
         "node_modules/@oxlint/binding-freebsd-x64": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-freebsd-x64/-/binding-freebsd-x64-1.88.0.tgz",
-            "integrity": "sha512-xTOdYOIqCufgIj0knvxu86FBfovP6QBiD7ngNva01gb8xPQCD5gXkE5APGczH35zStim1O3zqvFbLQmY85xXRg==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-freebsd-x64/-/binding-freebsd-x64-1.89.0.tgz",
+            "integrity": "sha512-0lNCA9Tl1n1FKpqy2/9ckp0kIuSrtJ/l9bMRgaEhOtM7TsOHshFuwOcvW8oA9teXLMOJT61LjEKWiaHDFGxF/w==",
             "cpu": [
                 "x64"
             ],
@@ -803,9 +803,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm-gnueabihf": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.88.0.tgz",
-            "integrity": "sha512-BLadtw88NdYJBrAtC1dYzrPfSP2d5zgx6iuZycdD0YmZBJ2Nqbit9Z4PSaIb6gxK25dweArGMPbOmq/0ugwUPg==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.89.0.tgz",
+            "integrity": "sha512-OTFEvi9W+JczaZD1Caj17SGCoW8H7TE+fvx0D7ATEWa1Lohn91UMxFQ6r145SiGy/yCxeIwptMys/RAM7gSVSQ==",
             "cpu": [
                 "arm"
             ],
@@ -820,9 +820,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm-musleabihf": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-1.88.0.tgz",
-            "integrity": "sha512-wILSczl/DaZsCcf7j7tvNbssp8hxEHIJxrv4j7+JjI3TAL1U/JTWbeUtoJJC/vo8+2hkTmHLYoKJjmiNbijdXw==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-1.89.0.tgz",
+            "integrity": "sha512-fRxgNHvBLswj6MrhW2uBq5UDhPRQlCbHeq/Nf8yuG9zOxhDsXqX/mi2PX1axgsQxMm88el7HLiJAzglAnflYxw==",
             "cpu": [
                 "arm"
             ],
@@ -837,9 +837,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm64-gnu": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.88.0.tgz",
-            "integrity": "sha512-jutT2Hy8JCuZuMwIFHo2HtyxfOfBJHyQxlBHBK1SL9W2f8n/WhjAP0FnDMz9d/mjhv9+QA0mx5AdQ9fDjsrFFg==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.89.0.tgz",
+            "integrity": "sha512-v9ENzHvwrQoYSWTtviH1pOYc7R9UovDxVofnck50cNmPihRRTcrg5X0UlRbLOZ7IVtxPOlh2hb7kDO+FpE8SfQ==",
             "cpu": [
                 "arm64"
             ],
@@ -857,9 +857,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm64-musl": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.88.0.tgz",
-            "integrity": "sha512-8N8iGV9hh4Lkeuq7QsEkjoXNRRflqR1G2qyoGYXcA0k5qllrdqmfylKEXyHIVERxqNDyMO4StqDQ0uLxXcBQAg==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.89.0.tgz",
+            "integrity": "sha512-vfffe8mQ484AzVadlUOFpgL+JDwhvs9hrzxTgQP1FVfi4ZEUUYeffXlzC9dFV7Dgnu5s/KrNKvfmG6HxBd/ISQ==",
             "cpu": [
                 "arm64"
             ],
@@ -877,9 +877,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-ppc64-gnu": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.88.0.tgz",
-            "integrity": "sha512-5ydcQt3znNQ/rGEWYRvpS2cK9+T18P2VYgnyJ+eloEAwi9YUmsXy5VGrRqNWIK6qzWwHGnEE3ojVqqQNo+f0hA==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.89.0.tgz",
+            "integrity": "sha512-Buonlp4hVS7RGNP5M7bPpGNQrenyzA2C64JcO/oz9C1c6dGOXJ7VEAnaiAMY7voou0JYyCJdvDVlFQc5DZX3DQ==",
             "cpu": [
                 "ppc64"
             ],
@@ -897,9 +897,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-riscv64-gnu": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-1.88.0.tgz",
-            "integrity": "sha512-iGx0uvFT54b/5DPJdEBCxYIrVB3v0uTy+JhRh3CyEp8/22BXDkG8rffkFwREdLsdj9mOrPbJYVOZw8ipcBuzjw==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-1.89.0.tgz",
+            "integrity": "sha512-1eVwJJrJ3lYIPT+cm7BcBBZZXY6IQZP/oyonaruTor/MrVyWOpvnwt1oD5CLdsHg5aVBIxXodQSvt+1gK6ck5w==",
             "cpu": [
                 "riscv64"
             ],
@@ -917,9 +917,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-riscv64-musl": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-1.88.0.tgz",
-            "integrity": "sha512-Wt47mKMWelVjRjuR7BCFxXkB0m79K1sTEbqMHRWciKUgo5iv7sWsF4RXSOyFYHD9zerNrkRZblnN273rhwOA1Q==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-1.89.0.tgz",
+            "integrity": "sha512-fRQQsKUGShdEL5Fl9o9uhj3grkZbeXKLv0icQ5tspUCNYSDy8wzzEcP1WC2bKdTQ0rSszbKlO3iiHORxV22DLg==",
             "cpu": [
                 "riscv64"
             ],
@@ -937,9 +937,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-s390x-gnu": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.88.0.tgz",
-            "integrity": "sha512-g3L12KCS4+1gtUt3RbJ4F+Yxx4LNmmZLEPfhd8rAHEJjJk2lAgNfnjGoP/phJyhG5WS6VbNYbJtadJelNfvTMA==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.89.0.tgz",
+            "integrity": "sha512-dEtYjIy6+fHcjKklsmtmMkZRhwHr2UbzjmpvuPtQYSeN9awQ2hx5JLms5Wvri+8P/NZtD8v5hfgHALUql+/Ycg==",
             "cpu": [
                 "s390x"
             ],
@@ -957,9 +957,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-x64-gnu": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.88.0.tgz",
-            "integrity": "sha512-og/XHVDOD9ZJgRiZkT9DgzQd4sr+JZW7e4l17Q/jVMZiIbeEd4uIu9iAoUbTF1gIvVZoRc4QDOxyVUvQGp4WHg==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.89.0.tgz",
+            "integrity": "sha512-hqjwIj5KOYM8Wjef/p7IruNi1iByLhSzbMBk62y22P/E8q7Jj0Pp+DeUTKTRYyZYCDtU1wEGlnWOnttHbyNIww==",
             "cpu": [
                 "x64"
             ],
@@ -977,9 +977,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-x64-musl": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-musl/-/binding-linux-x64-musl-1.88.0.tgz",
-            "integrity": "sha512-EmhBsp+xuKb6YbZNEMLBo80Xw71AZOIm18do8ni/GLX/Lw1XzNhVYpbxO1KasYtoAvrGtCOdCPULRlIE0bPbTQ==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-musl/-/binding-linux-x64-musl-1.89.0.tgz",
+            "integrity": "sha512-iAQN3e6o9UgUCcdGwqRx/jYcKbG3HK7ur3rH6lTqVcQeNGZ85AeWIg6cgn/edwFQ0ofEZZItMwkzyCVTahnvEA==",
             "cpu": [
                 "x64"
             ],
@@ -997,9 +997,9 @@
             }
         },
         "node_modules/@oxlint/binding-openharmony-arm64": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-openharmony-arm64/-/binding-openharmony-arm64-1.88.0.tgz",
-            "integrity": "sha512-DBUcx/KwYdg1DAz+G01P/GFv512J04EsZadbHptx2FTpWT/MWRg21ZToNHt9pnsfQRBQ3et/g+vqzbvrdAVbuA==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-openharmony-arm64/-/binding-openharmony-arm64-1.89.0.tgz",
+            "integrity": "sha512-MNxjEByz3N/7Q4qFQuPWvc14TpN9LoD3pECEDsJTZbP/wyB7U+hduUXEl7QAbbgVezFwsb9sWtNUO6XVBndOhg==",
             "cpu": [
                 "arm64"
             ],
@@ -1014,9 +1014,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-arm64-msvc": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.88.0.tgz",
-            "integrity": "sha512-xeVd0n4XG5HvynxfYvXi6uB+JvZbVZataowPS8cYpMbYg9mwE4sSyElFQd4LVJFifq8bRLDSR18XgEildmcXAg==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.89.0.tgz",
+            "integrity": "sha512-xxe+i9wfuFso/VnoL4mfj0UlzE+cfCFiUB06vkXCMyQdgVVmItF5FfAF4tATAktSU6uHruWR+FjqvAT9cHZZzg==",
             "cpu": [
                 "arm64"
             ],
@@ -1031,9 +1031,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-ia32-msvc": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-1.88.0.tgz",
-            "integrity": "sha512-MA6iOw//amleaz2mVMsZrA7NHlEexjTrhIxSMFCXQi6IUuQO+3Od00GZhr2iCYw6RFzMW36jkKK/WHBXMsoQAw==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-1.89.0.tgz",
+            "integrity": "sha512-saFy07cO94E664glwgLmKLI40HgTL1PY86y4T6+ud4niX4H0Kdqjcmqmjps7mQNdBytV5guGbXDdyQtRfeLbLA==",
             "cpu": [
                 "ia32"
             ],
@@ -1048,9 +1048,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-x64-msvc": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.88.0.tgz",
-            "integrity": "sha512-3Sz6rVWe8Dy+ufsXurFN1GX2dX43F/lQMSLelK9gFjiba7nHvLlqlhR5cHlWVnCpSqUY1hN9pyCX9XToe6ve6g==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.89.0.tgz",
+            "integrity": "sha512-hLFJ/o0f/dTJh/EW0vmcbREYSQO9tYgfiAAlsOkiLFiJuRRWvYtFELUXN5o2ijpSo/tlO1n+YlWN58tZwPG18A==",
             "cpu": [
                 "x64"
             ],
@@ -2860,7 +2860,7 @@
             "version": "19.3.0",
             "resolved": "https://registry.npmjs.org/@types/react/-/react-19.3.0.tgz",
             "integrity": "sha512-N0rFCuH9YoxG9/m61l9MfpJKfmLOVU0em7ipIz6TRgSSkvReLB9vL85GB+yr8Bs5leqpvg96JSwF4ZS1s4viQg==",
-            "devOptional": true,
+            "dev": true,
             "license": "MIT",
             "dependencies": {
                 "csstype": "^3.2.2"
@@ -2870,7 +2870,7 @@
             "version": "19.3.0",
             "resolved": "https://registry.npmjs.org/@types/react-dom/-/react-dom-19.3.0.tgz",
             "integrity": "sha512-ZI7bU42mZXXKHn/qNLEw2IrbiINU7X5+vfgdixBHkCNpYWXjKgfQ/P+uyGb5CjOLB9UcnTeg3rylQtV2hym44Q==",
-            "devOptional": true,
+            "dev": true,
             "license": "MIT",
             "peerDependencies": {
                 "@types/react": "^19.3.0"
@@ -2898,6 +2898,7 @@
             "cpu": [
                 "ppc64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -2914,6 +2915,7 @@
             "cpu": [
                 "arm64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -2930,6 +2932,7 @@
             "cpu": [
                 "x64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -2946,6 +2949,7 @@
             "cpu": [
                 "arm64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -2962,6 +2966,7 @@
             "cpu": [
                 "x64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -2978,6 +2983,7 @@
             "cpu": [
                 "arm"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -2994,6 +3000,7 @@
             "cpu": [
                 "arm64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -3010,6 +3017,7 @@
             "cpu": [
                 "loong64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -3026,6 +3034,7 @@
             "cpu": [
                 "mips64el"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -3042,6 +3051,7 @@
             "cpu": [
                 "ppc64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -3058,6 +3068,7 @@
             "cpu": [
                 "riscv64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -3074,6 +3085,7 @@
             "cpu": [
                 "s390x"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -3090,6 +3102,7 @@
             "cpu": [
                 "x64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -3106,6 +3119,7 @@
             "cpu": [
                 "arm64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -3122,6 +3136,7 @@
             "cpu": [
                 "x64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -3138,6 +3153,7 @@
             "cpu": [
                 "arm64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -3154,6 +3170,7 @@
             "cpu": [
                 "x64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -3170,6 +3187,7 @@
             "cpu": [
                 "x64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -3186,6 +3204,7 @@
             "cpu": [
                 "arm64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -3202,6 +3221,7 @@
             "cpu": [
                 "x64"
             ],
+            "dev": true,
             "license": "Apache-2.0",
             "optional": true,
             "os": [
@@ -3270,9 +3290,9 @@
             }
         },
         "node_modules/@vitest/mocker/node_modules/magic-string": {
-            "version": "1.4.3",
-            "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-1.4.3.tgz",
-            "integrity": "sha512-z12OxmaPGE0F4xlpGdjuAUckipLpQlTAuAmyGhNoD7ODpYUzvDfvtxUbjM/jwznyP178oju/KDdyi220wNJ0RQ==",
+            "version": "1.4.4",
+            "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-1.4.4.tgz",
+            "integrity": "sha512-jQz9sVhrZuphH4NrAIHSgkDJCluQO7Ioi4KGRLa7aTUjAODQ13hENX0YIytqYE/rIkO485gQG2LeBxJaW53kkQ==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -3308,7 +3328,7 @@
             "version": "8.20.0",
             "resolved": "https://registry.npmjs.org/ajv/-/ajv-8.20.0.tgz",
             "integrity": "sha512-Thbli+OlOj+iMPYFBVBfJ3OmCAnaSyNn4M1vz9T6Gka5Jt9ba/HIR56joy65tY6kx/FCF5VXNB819Y7/GUrBGA==",
-            "devOptional": true,
+            "dev": true,
             "license": "MIT",
             "dependencies": {
                 "fast-deep-equal": "^3.1.3",
@@ -3399,9 +3419,9 @@
             }
         },
         "node_modules/autoprefixer": {
-            "version": "10.6.1",
-            "resolved": "https://registry.npmjs.org/autoprefixer/-/autoprefixer-10.6.1.tgz",
-            "integrity": "sha512-cL1Qz6ADZhcEbny/8HPfe99J6HhNoYtpX2LFLIbhgGE7Q1hlQVkYFdetDN7Id3KiQxhDrHwzlHr/YQCnZ8+xSA==",
+            "version": "10.6.2",
+            "resolved": "https://registry.npmjs.org/autoprefixer/-/autoprefixer-10.6.2.tgz",
+            "integrity": "sha512-VOw9/yGTGwPPgzFcODtcv6zhEPIeIWkRSe10L2ri2f5vZ7ID7lCt6jZzRF5/ubgOZ+szYydmEF5AYsA5jxX1tA==",
             "dev": true,
             "funding": [
                 {
@@ -3442,9 +3462,9 @@
             "license": "MIT"
         },
         "node_modules/baseline-browser-mapping": {
-            "version": "2.11.30",
-            "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.30.tgz",
-            "integrity": "sha512-YJs6Pz17RMNv8HoyKREtCY38E3BV1nPkWVmIb+XN1uHC1Vqt3KZCH/uJH9ZKRoiKb/icZ6tvehyee6RZNbFfRA==",
+            "version": "2.11.33",
+            "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.33.tgz",
+            "integrity": "sha512-yiVKDX+qCMRKBE084lXvq9EcwFUhKZ2nU8TK1EQQuOgPNR/lmbGxXOeDdlGUqC2Zz11Cs9rk1d/8NfgBmlkt0w==",
             "dev": true,
             "license": "Apache-2.0",
             "bin": {
@@ -3474,9 +3494,9 @@
             }
         },
         "node_modules/browserslist": {
-            "version": "4.29.4",
-            "resolved": "https://registry.npmjs.org/browserslist/-/browserslist-4.29.4.tgz",
-            "integrity": "sha512-2TcbbiwXEq+N0kD36tykpCfyyQigUXmuwNQbnPp4Xk4PX9JOqVIKjJlIDjpH7uY6tmRGoAd+apeT1p60T8wsdA==",
+            "version": "4.29.5",
+            "resolved": "https://registry.npmjs.org/browserslist/-/browserslist-4.29.5.tgz",
+            "integrity": "sha512-khTmKu5NGYTotqcYo8Bew2k4RAE9PuXRSFRXG2lQBrCEQHyeQ/vX6gKMxfokwywBsLiXZMnHsmWMG1pnO8J7uQ==",
             "dev": true,
             "funding": [
                 {
@@ -3494,10 +3514,10 @@
             ],
             "license": "MIT",
             "dependencies": {
-                "baseline-browser-mapping": "^2.11.29",
-                "caniuse-lite": "^1.0.30001816",
-                "electron-to-chromium": "^1.5.459",
-                "node-releases": "^2.0.59",
+                "baseline-browser-mapping": "^2.11.33",
+                "caniuse-lite": "^1.0.30001819",
+                "electron-to-chromium": "^1.5.464",
+                "node-releases": "^2.0.60",
                 "update-browserslist-db": "^1.3.4"
             },
             "bin": {
@@ -3723,7 +3743,7 @@
             "version": "3.2.3",
             "resolved": "https://registry.npmjs.org/csstype/-/csstype-3.2.3.tgz",
             "integrity": "sha512-z1HGKcYy2xA8AGQfwrn0PAy+PB7X/GSj3UVJW9qKyn43xWa+gl5nXmU4qqLMRzWVLFC8KusUX8T/0kCiOYpAIQ==",
-            "devOptional": true,
+            "dev": true,
             "license": "MIT"
         },
         "node_modules/data-urls": {
@@ -3850,9 +3870,9 @@
             }
         },
         "node_modules/electron-to-chromium": {
-            "version": "1.5.463",
-            "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.463.tgz",
-            "integrity": "sha512-nVWNU6ltFjopvOdD44J4zoBkgO0M+WZiFKKFV7EjebOH9z0KNphk6bCEjplXtJofL21ARIuuwWOCsFkBVklm6w==",
+            "version": "1.5.465",
+            "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.465.tgz",
+            "integrity": "sha512-zg4iUpbeGw7YNZsswc2xKr2uiBex2d8dELAXo92Icw3but1ULbrvK8USe6wVLaWjgJnKBARv0pchx9Owktx6wQ==",
             "dev": true,
             "license": "ISC"
         },
@@ -3897,9 +3917,9 @@
             "license": "MIT"
         },
         "node_modules/es-toolkit": {
-            "version": "1.52.0",
-            "resolved": "https://registry.npmjs.org/es-toolkit/-/es-toolkit-1.52.0.tgz",
-            "integrity": "sha512-XTNEJQh1tY1ZJVcf6ayP/2n4ZPyaHlW2FWs7xvw5ddPuhUVjLD3olQVQS7kf58JbAB48iL0uL/jerTrjtV3lDA==",
+            "version": "1.53.0",
+            "resolved": "https://registry.npmjs.org/es-toolkit/-/es-toolkit-1.53.0.tgz",
+            "integrity": "sha512-3+AYXp9fmJ/UhHBMYj2/U+RaUouMD90SzoItyDOB2Za7W6dB7fQApFGnZPl2MF6K8/Tv1koh1JyirSx/kju6Pw==",
             "dev": true,
             "license": "MIT",
             "workspaces": [
@@ -3970,7 +3990,7 @@
             "version": "3.1.3",
             "resolved": "https://registry.npmjs.org/fast-deep-equal/-/fast-deep-equal-3.1.3.tgz",
             "integrity": "sha512-f3qQ9oQy9j2AhBe/H9VC91wLmKBCCU/gDOnKNAYG5hswO7BLKj09Hc5HYNz9cGI++xlpDCIgDaitVs03ATR84Q==",
-            "devOptional": true,
+            "dev": true,
             "license": "MIT"
         },
         "node_modules/fast-safe-stringify": {
@@ -3984,7 +4004,7 @@
             "version": "3.1.9",
             "resolved": "https://registry.npmjs.org/fast-uri/-/fast-uri-3.1.9.tgz",
             "integrity": "sha512-hS/0Wt3Ya043oKXs0sIxrMpKQITXhMLIrVAKKXi4gozGC9v7YRWVnXIZzjNPTO02M9BdxLCWqK1yRXgNziVyJQ==",
-            "devOptional": true,
+            "dev": true,
             "funding": [
                 {
                     "type": "github",
@@ -4132,9 +4152,9 @@
             "license": "MIT"
         },
         "node_modules/i18next": {
-            "version": "26.5.5",
-            "resolved": "https://registry.npmjs.org/i18next/-/i18next-26.5.5.tgz",
-            "integrity": "sha512-txdaNOlnZCdiTMSlEzl5hUJU8TC9R4J/RCR1G7XrDPbWT2t3mR142QPz84ZuZeXDt3yq+9zmsdPiakxYtmp3fw==",
+            "version": "26.5.11",
+            "resolved": "https://registry.npmjs.org/i18next/-/i18next-26.5.11.tgz",
+            "integrity": "sha512-Wc0klBPKxqZ2tL2qdAnF8xvvnWgr1IMGSY2ikTiAvaFVbz7xiFARtkoU4RidBDw1SyziGROp0qxu6qnJ7l2Wug==",
             "funding": [
                 {
                     "type": "individual",
@@ -4160,12 +4180,12 @@
             }
         },
         "node_modules/i18next-browser-languagedetector": {
-            "version": "8.2.1",
-            "resolved": "https://registry.npmjs.org/i18next-browser-languagedetector/-/i18next-browser-languagedetector-8.2.1.tgz",
-            "integrity": "sha512-bZg8+4bdmaOiApD7N7BPT9W8MLZG+nPTOFlLiJiT8uzKXFjhxw4v2ierCXOwB5sFDMtuA5G4kgYZ0AznZxQ/cw==",
+            "version": "8.2.3",
+            "resolved": "https://registry.npmjs.org/i18next-browser-languagedetector/-/i18next-browser-languagedetector-8.2.3.tgz",
+            "integrity": "sha512-0jSTK3ncpXj9MFdxRz+TVTKDkSvYH8ifB/OCmUdEMprvXC3vy7kEvdKpj0yYB72B0UKEHJLPMEeRVC/UXroWnw==",
             "license": "MIT",
             "dependencies": {
-                "@babel/runtime": "^7.23.2"
+                "@babel/runtime": "^7.29.2"
             }
         },
         "node_modules/is-fullwidth-code-point": {
@@ -4200,28 +4220,6 @@
                 "jiti": "lib/jiti-cli.mjs"
             }
         },
-        "node_modules/jotai": {
-            "version": "3.0.1",
-            "resolved": "https://registry.npmjs.org/jotai/-/jotai-3.0.1.tgz",
-            "integrity": "sha512-6tS7wY9otdiNp26Wqb/1ds3OuVJVoV+tJlN4hpLrYmfFf/t9bauVt+zKBNSpS5qSl5h6GieVQ+OknVraZX+udQ==",
-            "license": "MIT",
-            "peer": true,
-            "engines": {
-                "node": ">=22.12.0"
-            },
-            "peerDependencies": {
-                "@types/react": ">=18.0.0",
-                "react": ">=18.0.0"
-            },
-            "peerDependenciesMeta": {
-                "@types/react": {
-                    "optional": true
-                },
-                "react": {
-                    "optional": true
-                }
-            }
-        },
         "node_modules/jotai-zustand": {
             "version": "0.6.0",
             "resolved": "https://registry.npmjs.org/jotai-zustand/-/jotai-zustand-0.6.0.tgz",
@@ -4316,7 +4314,7 @@
             "version": "1.0.0",
             "resolved": "https://registry.npmjs.org/json-schema-traverse/-/json-schema-traverse-1.0.0.tgz",
             "integrity": "sha512-NM8/P9n3XjXhIZn1lLhkFaACTOURQXjWhV4BA/RnOv8xvgqtqpAX9IO4mRQxSx1Rlo4tqzeqb0sOlruaOy3dug==",
-            "devOptional": true,
+            "dev": true,
             "license": "MIT"
         },
         "node_modules/lightningcss": {
@@ -4923,9 +4921,9 @@
             "license": "MIT"
         },
         "node_modules/oxlint": {
-            "version": "1.88.0",
-            "resolved": "https://registry.npmjs.org/oxlint/-/oxlint-1.88.0.tgz",
-            "integrity": "sha512-uIcFgw8BmqvFRGzH5+r7d2zJMEexwNSrEmM6WQNnGh3VkO0XYTEFoyxyNE6tjKMUib9Cue4XJA2DoWruO5D6aw==",
+            "version": "1.89.0",
+            "resolved": "https://registry.npmjs.org/oxlint/-/oxlint-1.89.0.tgz",
+            "integrity": "sha512-a25hkfo61okGPvJz432fRIPoxlKtNnOVy9w4rzrmGgNm4iVTPwpSQlmdqNWnp6p9QyyPVfAZRgnf5XvSBZFk/A==",
             "dev": true,
             "license": "MIT",
             "bin": {
@@ -4938,25 +4936,25 @@
                 "url": "https://github.com/sponsors/oxc-project"
             },
             "optionalDependencies": {
-                "@oxlint/binding-android-arm-eabi": "1.88.0",
-                "@oxlint/binding-android-arm64": "1.88.0",
-                "@oxlint/binding-darwin-arm64": "1.88.0",
-                "@oxlint/binding-darwin-x64": "1.88.0",
-                "@oxlint/binding-freebsd-x64": "1.88.0",
-                "@oxlint/binding-linux-arm-gnueabihf": "1.88.0",
-                "@oxlint/binding-linux-arm-musleabihf": "1.88.0",
-                "@oxlint/binding-linux-arm64-gnu": "1.88.0",
-                "@oxlint/binding-linux-arm64-musl": "1.88.0",
-                "@oxlint/binding-linux-ppc64-gnu": "1.88.0",
-                "@oxlint/binding-linux-riscv64-gnu": "1.88.0",
-                "@oxlint/binding-linux-riscv64-musl": "1.88.0",
-                "@oxlint/binding-linux-s390x-gnu": "1.88.0",
-                "@oxlint/binding-linux-x64-gnu": "1.88.0",
-                "@oxlint/binding-linux-x64-musl": "1.88.0",
-                "@oxlint/binding-openharmony-arm64": "1.88.0",
-                "@oxlint/binding-win32-arm64-msvc": "1.88.0",
-                "@oxlint/binding-win32-ia32-msvc": "1.88.0",
-                "@oxlint/binding-win32-x64-msvc": "1.88.0"
+                "@oxlint/binding-android-arm-eabi": "1.89.0",
+                "@oxlint/binding-android-arm64": "1.89.0",
+                "@oxlint/binding-darwin-arm64": "1.89.0",
+                "@oxlint/binding-darwin-x64": "1.89.0",
+                "@oxlint/binding-freebsd-x64": "1.89.0",
+                "@oxlint/binding-linux-arm-gnueabihf": "1.89.0",
+                "@oxlint/binding-linux-arm-musleabihf": "1.89.0",
+                "@oxlint/binding-linux-arm64-gnu": "1.89.0",
+                "@oxlint/binding-linux-arm64-musl": "1.89.0",
+                "@oxlint/binding-linux-ppc64-gnu": "1.89.0",
+                "@oxlint/binding-linux-riscv64-gnu": "1.89.0",
+                "@oxlint/binding-linux-riscv64-musl": "1.89.0",
+                "@oxlint/binding-linux-s390x-gnu": "1.89.0",
+                "@oxlint/binding-linux-x64-gnu": "1.89.0",
+                "@oxlint/binding-linux-x64-musl": "1.89.0",
+                "@oxlint/binding-openharmony-arm64": "1.89.0",
+                "@oxlint/binding-win32-arm64-msvc": "1.89.0",
+                "@oxlint/binding-win32-ia32-msvc": "1.89.0",
+                "@oxlint/binding-win32-x64-msvc": "1.89.0"
             },
             "peerDependencies": {
                 "oxlint-tsgolint": ">=7.0.2003",
@@ -5081,9 +5079,9 @@
             }
         },
         "node_modules/postcss": {
-            "version": "8.5.30",
-            "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.30.tgz",
-            "integrity": "sha512-zkd+e9S1AQHhmaBKye9zlFHWjOwVgqXl1q3ECYy8561K7qxR2cREf/STLskulBFd78k6AOFeA+ff1TtEzk9bAA==",
+            "version": "8.5.31",
+            "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.31.tgz",
+            "integrity": "sha512-YUbWYCgErwnMAVkjUnYa+KlMBzGpHwiIt/DE7f0G33AuX2LH9UcTk6KgWxd3zRU+pN3u/C+Xl3EnMLM4Hea7Sg==",
             "funding": [
                 {
                     "type": "opencollective",
@@ -5115,22 +5113,6 @@
             "dev": true,
             "license": "MIT"
         },
-        "node_modules/prettier": {
-            "version": "3.9.10",
-            "resolved": "https://registry.npmjs.org/prettier/-/prettier-3.9.10.tgz",
-            "integrity": "sha512-skGHTH1Yb9QvaTC4hWnRTzEYtCpApF0UMBPz+t/0ZPzP8ihefo/btKd+QA7pUE0fEwA1SbS/NmhyEcstdXOIdA==",
-            "license": "MIT",
-            "peer": true,
-            "bin": {
-                "prettier": "bin/prettier.cjs"
-            },
-            "engines": {
-                "node": ">=14"
-            },
-            "funding": {
-                "url": "https://github.com/prettier/prettier?sponsor=1"
-            }
-        },
         "node_modules/prettier-plugin-tailwindcss": {
             "version": "0.8.1",
             "resolved": "https://registry.npmjs.org/prettier-plugin-tailwindcss/-/prettier-plugin-tailwindcss-0.8.1.tgz",
@@ -5293,9 +5275,9 @@
             }
         },
         "node_modules/react-hook-form": {
-            "version": "7.90.0",
-            "resolved": "https://registry.npmjs.org/react-hook-form/-/react-hook-form-7.90.0.tgz",
-            "integrity": "sha512-+NdG0FLzCPhFOp2NNxaUYLF9fyZhNjx9FTBBSYWF71/l6BBlmIc/j6xlp3DbaHWLJbIG7Zd8oznA19xJClU97w==",
+            "version": "7.91.0",
+            "resolved": "https://registry.npmjs.org/react-hook-form/-/react-hook-form-7.91.0.tgz",
+            "integrity": "sha512-5BEBUnCBwa28AFXYTYmOaB/+CSpJ/+CWVASHEvIGUzFdHyUiPHeRhG7r5hOZ8nZi0yP7pbHdFNXO/p31EKTJFQ==",
             "license": "MIT",
             "engines": {
                 "node": ">=18.0.0"
@@ -5315,9 +5297,9 @@
             }
         },
         "node_modules/react-i18next": {
-            "version": "17.1.2",
-            "resolved": "https://registry.npmjs.org/react-i18next/-/react-i18next-17.1.2.tgz",
-            "integrity": "sha512-v/dCmObvAI/4yj1rlcsiKn08BDfaJ/MZxQAkbILssfm3K0zglRAj+DQ5uJjhKyLrxDiCfw9Ay5PXAeiE7Y6LCQ==",
+            "version": "17.1.9",
+            "resolved": "https://registry.npmjs.org/react-i18next/-/react-i18next-17.1.9.tgz",
+            "integrity": "sha512-OgYqIH13XHPlWTaaI795Dz+k2AdKnXcOxNQVnf750T8Ij0TYWp1nYvXRpoJBulPqlyk2OAbn1PM4tFKiIj/byA==",
             "license": "MIT",
             "dependencies": {
                 "@babel/runtime": "^7.29.7",
@@ -5503,7 +5485,7 @@
             "version": "2.0.2",
             "resolved": "https://registry.npmjs.org/require-from-string/-/require-from-string-2.0.2.tgz",
             "integrity": "sha512-Xf0nWe6RseziFMu+Ap9biiUbmplq6S9/p+7w7YXP/JBHhrUDDUhwa+vANyubuqfZWTveU//DYVGsDG7RKL/vEw==",
-            "devOptional": true,
+            "dev": true,
             "license": "MIT",
             "engines": {
                 "node": ">=0.10.0"
@@ -5563,9 +5545,9 @@
             "license": "MIT"
         },
         "node_modules/set-cookie-parser": {
-            "version": "2.7.2",
-            "resolved": "https://registry.npmjs.org/set-cookie-parser/-/set-cookie-parser-2.7.2.tgz",
-            "integrity": "sha512-oeM1lpU/UvhTxw+g3cIfxXHyJRc/uidd3yK1P242gzHds0udQBYzs3y8j4gCCW+ZJ7ad0yctld8RYO+bdurlvw==",
+            "version": "2.7.3",
+            "resolved": "https://registry.npmjs.org/set-cookie-parser/-/set-cookie-parser-2.7.3.tgz",
+            "integrity": "sha512-irZHtTqurLna57KQG/s+fzOwv/J6XSH4cs8M/vsrY3uCaQ3S6+QJguAH0WdN47SXlk82voMZ4naWMQf8fdEoIg==",
             "license": "MIT"
         },
         "node_modules/should": {
@@ -5629,9 +5611,9 @@
             "license": "MIT"
         },
         "node_modules/simple-icons": {
-            "version": "16.35.0",
-            "resolved": "https://registry.npmjs.org/simple-icons/-/simple-icons-16.35.0.tgz",
-            "integrity": "sha512-TCfl/2+GTrx0nCo4pEWGvxhOb8c6NsqOU1OpwjtF4lwJAthB8IYVD0fuIMjLMg6JFuG1YBO0t1iETQqJLqkoJA==",
+            "version": "16.36.0",
+            "resolved": "https://registry.npmjs.org/simple-icons/-/simple-icons-16.36.0.tgz",
+            "integrity": "sha512-+VNPPkqSOLidFeSgBKUWX4n50WPpDC09hav+BgS26anIF1oQOlGBb8LvwGR+6fYRjo+B6CiKzNBceMPkSVXANQ==",
             "funding": [
                 {
                     "type": "opencollective",
@@ -5990,7 +5972,7 @@
             "version": "7.0.2",
             "resolved": "https://registry.npmjs.org/typescript/-/typescript-7.0.2.tgz",
             "integrity": "sha512-8FYau96o3NKOhbjKi/qNvG/W5jhzxkbdm5sj9AbZ/5T5sWqn3hJgLfGx27sRKZWTvyzCP8dLRBTf5tBTSRVUNA==",
-            "devOptional": true,
+            "dev": true,
             "license": "Apache-2.0",
             "bin": {
                 "tsc": "bin/tsc"
@@ -6569,9 +6551,9 @@
             }
         },
         "node_modules/vitest/node_modules/magic-string": {
-            "version": "1.4.3",
-            "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-1.4.3.tgz",
-            "integrity": "sha512-z12OxmaPGE0F4xlpGdjuAUckipLpQlTAuAmyGhNoD7ODpYUzvDfvtxUbjM/jwznyP178oju/KDdyi220wNJ0RQ==",
+            "version": "1.4.4",
+            "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-1.4.4.tgz",
+            "integrity": "sha512-jQz9sVhrZuphH4NrAIHSgkDJCluQO7Ioi4KGRLa7aTUjAODQ13hENX0YIytqYE/rIkO485gQG2LeBxJaW53kkQ==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
diff --git a/pkgs/by-name/ne/nezha-theme-admin/package.nix b/pkgs/by-name/ne/nezha-theme-admin/package.nix
index ad2d8b3c10c5..adaa27b51d1e 100644
--- a/pkgs/by-name/ne/nezha-theme-admin/package.nix
+++ b/pkgs/by-name/ne/nezha-theme-admin/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "nezha-theme-admin";
-  version = "2.4.0";
+  version = "2.6.1";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "admin-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0clBCOV5T734rmU3erZ7DHZpILP9I/zlMnEQdQ9jDA4=";
+    hash = "sha256-rLavWiGNyBjpbaFAsetmWAJvYXdzHLYawlHOUzhQ4/U=";
   };
 
   # TODO: Remove after upstream fixes resolved missing.
@@ -20,7 +20,8 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-pVTIKEhCgAa6UZKt0dJ1VlTKUvNMUjx4mqoeFZqJ1io=";
+  npmDepsHash = "sha256-6qQcsiIglaUcvdqcU6lm5MXNvfL0CvzZmC2TETWUXPI=";
+  npmFlags = [ "--legacy-peer-deps" ];
   npmPackFlags = [ "--ignore-scripts" ];
   npmBuildScript = "build-ignore-error";
 
@@ -39,7 +40,7 @@ buildNpmPackage (finalAttrs: {
     description = "Nezha monitoring admin frontend";
     homepage = "https://github.com/nezhahq/admin-frontend";
     changelog = "https://github.com/nezhahq/admin-frontend/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.asl20;
+    license = lib.licenses.wtfpl;
     maintainers = with lib.maintainers; [ moraxyc ];
   };
 })
diff --git a/pkgs/by-name/ne/nezha-theme-admin/update.sh b/pkgs/by-name/ne/nezha-theme-admin/update.sh
index e947d67ae61a..a5c9ed6f6e96 100755
--- a/pkgs/by-name/ne/nezha-theme-admin/update.sh
+++ b/pkgs/by-name/ne/nezha-theme-admin/update.sh
@@ -17,7 +17,7 @@ trap 'rm -rf -- "${TMPDIR}"' EXIT
 git clone "https://github.com/nezhahq/admin-frontend" -b "v$version" "$TMPDIR/src"
 pushd "$TMPDIR/src"
 rm package-lock.json
-npm install --package-lock-only --ignore-scripts
+npm install --package-lock-only --ignore-scripts --legacy-peer-deps
 popd
 
 cp "$TMPDIR/src/package-lock.json" pkgs/by-name/ne/nezha-theme-admin/
