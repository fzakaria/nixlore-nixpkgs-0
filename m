From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nezha-theme-admin: 2.3.8 -> 2.4.0
Date: Fri, 23 Oct 2026 04:39:54 +0000
Message-ID: <577661.patch.eac240618afc@nixpkgs.nixlore.dev>
In-Reply-To: <577661@nixpkgs.nixlore.dev>
References: <577661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577661/commits/eac240618afc8cd905fa9b3c8ba485081d66bb67
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2292200f370b739f1cfcb37af3fc491179f71371)
---
 .../ne/nezha-theme-admin/package-lock.json    | 589 +++++++++---------
 pkgs/by-name/ne/nezha-theme-admin/package.nix |   6 +-
 2 files changed, 283 insertions(+), 312 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-theme-admin/package-lock.json b/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
index 8ecbb8cb4347..895a55e9f4da 100644
--- a/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
+++ b/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
@@ -9,22 +9,22 @@
             "version": "0.0.0",
             "dependencies": {
                 "@hookform/resolvers": "^5.9.1",
-                "@radix-ui/react-alert-dialog": "^1.1.23",
-                "@radix-ui/react-avatar": "^1.2.6",
-                "@radix-ui/react-checkbox": "^1.3.11",
+                "@radix-ui/react-alert-dialog": "^1.2.1",
+                "@radix-ui/react-avatar": "^1.3.1",
+                "@radix-ui/react-checkbox": "^1.4.1",
                 "@radix-ui/react-dialog": "^1.1.15",
-                "@radix-ui/react-dropdown-menu": "^2.1.24",
-                "@radix-ui/react-label": "^2.1.15",
-                "@radix-ui/react-navigation-menu": "^1.2.22",
-                "@radix-ui/react-popover": "^1.1.23",
-                "@radix-ui/react-scroll-area": "^1.2.18",
-                "@radix-ui/react-select": "^2.3.7",
-                "@radix-ui/react-separator": "^1.1.15",
-                "@radix-ui/react-slot": "^1.3.3",
-                "@radix-ui/react-switch": "^1.3.7",
-                "@radix-ui/react-tabs": "^1.1.21",
+                "@radix-ui/react-dropdown-menu": "^2.2.1",
+                "@radix-ui/react-label": "^2.1.17",
+                "@radix-ui/react-navigation-menu": "^1.4.1",
+                "@radix-ui/react-popover": "^1.3.1",
+                "@radix-ui/react-scroll-area": "^1.4.0",
+                "@radix-ui/react-select": "^2.4.1",
+                "@radix-ui/react-separator": "^1.2.0",
+                "@radix-ui/react-slot": "^1.5.0",
+                "@radix-ui/react-switch": "^1.4.1",
+                "@radix-ui/react-tabs": "^1.2.1",
                 "@tailwindcss/postcss": "^4.3.3",
-                "@tanstack/react-table": "^9.2.4",
+                "@tanstack/react-table": "^9.3.1",
                 "@trivago/prettier-plugin-sort-imports": "^6.0.2",
                 "@types/luxon": "^3.7.6",
                 "@xterm/addon-fit": "^0.11.0",
@@ -34,47 +34,47 @@
                 "cmdk": "^1.1.1",
                 "copy-to-clipboard": "^4.0.2",
                 "date-fns": "^4.4.0",
-                "framer-motion": "^13.4.6",
-                "i18next": "^26.4.2",
+                "framer-motion": "^14.2.0",
+                "i18next": "^26.4.4",
                 "i18next-browser-languagedetector": "^8.2.1",
                 "jotai-zustand": "^0.6.0",
-                "lucide-react": "^1.49.0",
+                "lucide-react": "^1.56.0",
                 "luxon": "^3.7.2",
                 "next-themes": "^0.4.6",
                 "prettier-plugin-tailwindcss": "^0.8.1",
                 "react": "^19.3.0",
-                "react-day-picker": "^10.0.1",
+                "react-day-picker": "^10.0.2",
                 "react-dom": "^19.3.0",
-                "react-hook-form": "^7.89.0",
-                "react-i18next": "^17.0.15",
+                "react-hook-form": "^7.90.0",
+                "react-i18next": "^17.0.16",
                 "react-router-dom": "^7.18.4",
-                "react-virtuoso": "^4.18.16",
-                "simple-icons": "^16.33.0",
+                "react-virtuoso": "^4.18.19",
+                "simple-icons": "^16.35.0",
                 "sonner": "^2.0.8",
                 "swr": "^2.5.1",
                 "tailwind-merge": "^3.7.0",
                 "tailwindcss-animate": "^1.0.7",
                 "vaul": "^1.1.2",
-                "zod": "^4.6.5",
+                "zod": "^4.6.7",
                 "zustand": "^5.0.15"
             },
             "devDependencies": {
-                "@playwright/test": "^1.63.0",
+                "@playwright/test": "^1.64.0",
                 "@testing-library/dom": "^10.4.2",
                 "@testing-library/react": "^16.3.3",
-                "@types/node": "^26.6.3",
+                "@types/node": "^26.6.5",
                 "@types/react": "^19.3.0",
                 "@types/react-dom": "^19.3.0",
-                "@vitejs/plugin-react": "^6.1.1",
+                "@vitejs/plugin-react": "^6.1.2",
                 "autoprefixer": "^10.6.1",
-                "jsdom": "^30.1.1",
-                "oxlint": "1.86.0",
-                "postcss": "8.5.28",
+                "jsdom": "^30.1.2",
+                "oxlint": "1.88.0",
+                "postcss": "8.5.30",
                 "swagger-typescript-api": "^13.13.0",
                 "tailwindcss": "4.3.3",
                 "typescript": "~7.0.2",
-                "vite": "^8.3.1",
-                "vitest": "^5.0.2"
+                "vite": "^8.3.4",
+                "vitest": "^5.0.4"
             }
         },
         "node_modules/@alloc/quick-lru": {
@@ -142,9 +142,9 @@
             }
         },
         "node_modules/@asamuzakjp/css-color": {
-            "version": "7.1.5",
-            "resolved": "https://registry.npmjs.org/@asamuzakjp/css-color/-/css-color-7.1.5.tgz",
-            "integrity": "sha512-jCpAvj8apa7SKHZYogk0rbXB3Kb0hLFrpkWF+Ap+vBA5rirItnpv9NKyAyEuDuFizvl0qwnj6JWR70RGJ0rOlw==",
+            "version": "7.1.7",
+            "resolved": "https://registry.npmjs.org/@asamuzakjp/css-color/-/css-color-7.1.7.tgz",
+            "integrity": "sha512-Q7ioeear07HwixdIitIn9KS1LZi97CEDFCSjPNm9v+y8KNbsu9q4Lrd4zUQW4faED+E7qxvfeVnbNRW46wFKuw==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -159,9 +159,9 @@
             }
         },
         "node_modules/@asamuzakjp/dom-selector": {
-            "version": "9.2.4",
-            "resolved": "https://registry.npmjs.org/@asamuzakjp/dom-selector/-/dom-selector-9.2.4.tgz",
-            "integrity": "sha512-YnVzxDxLaqL0t7Q4wfcgHZjg55Wm6y5EaO7Bhu3q9J7wq/8iw3PhsnWiOQhYekx4VexnbkgWpTT6n+QIV7kczw==",
+            "version": "10.0.4",
+            "resolved": "https://registry.npmjs.org/@asamuzakjp/dom-selector/-/dom-selector-10.0.4.tgz",
+            "integrity": "sha512-A6f1nKy99I6tyoK82U6kBHvQQZmdHmTmPzJYPY/0eaOW0r8/qPmEOwjGHs+hL/vCgOwQTupu4LT1XtXNUuDruA==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -553,9 +553,9 @@
             "license": "MIT"
         },
         "node_modules/@hookform/resolvers": {
-            "version": "5.9.1",
-            "resolved": "https://registry.npmjs.org/@hookform/resolvers/-/resolvers-5.9.1.tgz",
-            "integrity": "sha512-7b7vsbraJxKgjVSA1Nur9tLwj539WGJUBLA7QNvXnFoT2pM5Z7G+6rlukk4B2/QrTZy6huRtH6wKeESPKuIr6w==",
+            "version": "5.9.2",
+            "resolved": "https://registry.npmjs.org/@hookform/resolvers/-/resolvers-5.9.2.tgz",
+            "integrity": "sha512-RtjTnZqsC38s4NKp2XO3fD8IA5uyN4tB7McQ5C6uiMPcV+WWO8F+wVa3e+BXUpH2ScgxghAlwFRMVqjT9WChAQ==",
             "license": "MIT",
             "dependencies": {
                 "@standard-schema/utils": "^0.3.0"
@@ -569,7 +569,7 @@
                 "ajv-errors": "^3.0.0",
                 "ajv-formats": "^2.1.1",
                 "arktype": "^2.0.0",
-                "ata-validator": "^1.2.0",
+                "ata-validator": "^1.23.0",
                 "class-transformer": ">=0.4.0",
                 "class-validator": ">=0.12.0",
                 "computed-types": "^1.0.0",
@@ -708,9 +708,9 @@
             }
         },
         "node_modules/@oxc-project/types": {
-            "version": "0.154.0",
-            "resolved": "https://registry.npmjs.org/@oxc-project/types/-/types-0.154.0.tgz",
-            "integrity": "sha512-KYOUGQFlLWR+s4QMV2Q9ko38TZm7EdO87Qm7rvZLqk/webse/cDjtyxKhg/47l0byCbs/k46LT8qc4PKjAikzA==",
+            "version": "0.155.0",
+            "resolved": "https://registry.npmjs.org/@oxc-project/types/-/types-0.155.0.tgz",
+            "integrity": "sha512-SeE8JPwW1xs1tHeNycjUtUBdhorRa8o4jlvjwk49R7/Z291i+4DQa7JJIgOm/TaYQZx+QrPQbVJ/9c8dMIZN8Q==",
             "dev": true,
             "license": "MIT",
             "funding": {
@@ -718,9 +718,9 @@
             }
         },
         "node_modules/@oxlint/binding-android-arm-eabi": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm-eabi/-/binding-android-arm-eabi-1.86.0.tgz",
-            "integrity": "sha512-63Ozq6yQn79B2UxjSZ9huJmI+3/ZPI7hxAe6TyFh9oQL447KnIMoffOdtog+h4KILbQr61ZRvFPW5gYbAUgpgQ==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm-eabi/-/binding-android-arm-eabi-1.88.0.tgz",
+            "integrity": "sha512-k6Fgkf86ubfeH4GvqYsRolfuVAp0pfYVZvifSlXNHPdMaWUOfxUrmLEeDD7hF6U2oJuhsVxhSWq86/xCJ+9MmA==",
             "cpu": [
                 "arm"
             ],
@@ -735,9 +735,9 @@
             }
         },
         "node_modules/@oxlint/binding-android-arm64": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm64/-/binding-android-arm64-1.86.0.tgz",
-            "integrity": "sha512-JdLGp44phbf/0Du236Dt06yfK6Qw8xhTFeDvHJdjk167r59OfP5+BL31mgMYVnswS8e+j6tFuccSY0QDC/lgCw==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm64/-/binding-android-arm64-1.88.0.tgz",
+            "integrity": "sha512-AsIyhl9o1ejwtac7NMbhKpMdSml6NWR0ljKjZERxC8OHYDAW8o/Om9n1QHVLi4VCEUo42Zte2/Op9kyoGpJZMg==",
             "cpu": [
                 "arm64"
             ],
@@ -752,9 +752,9 @@
             }
         },
         "node_modules/@oxlint/binding-darwin-arm64": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-arm64/-/binding-darwin-arm64-1.86.0.tgz",
-            "integrity": "sha512-h+vkOr4ik6KLFCXdtNVEj9xfnXfNUpPoF95QjORdhiSpLqQePzcN81kGHjAgsw1/G7WBWK5KsFKbI2UK8EyzMA==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-arm64/-/binding-darwin-arm64-1.88.0.tgz",
+            "integrity": "sha512-qgBjB7eEKcCB4RqjXGuoSZq74g0wD09fWFJ+HWcCJcKaga8TeUHtb+BY0SsxdleSLBgx4RZ7qmgo0EzqEq7JoQ==",
             "cpu": [
                 "arm64"
             ],
@@ -769,9 +769,9 @@
             }
         },
         "node_modules/@oxlint/binding-darwin-x64": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-x64/-/binding-darwin-x64-1.86.0.tgz",
-            "integrity": "sha512-wbglRuH5eKsp68keTOOeKDHU1astWSRYFsh2bwKQTAPb44rD6kVgzYI1ZrAJRTc6/7PH55ZXFCQx0rQXrj0UdA==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-x64/-/binding-darwin-x64-1.88.0.tgz",
+            "integrity": "sha512-sCz3X5Mw/xdzEzn4fsCt1Iq8NKJnGNfhR+b9B5k+4DysYAHsmIhYoocnBPiQ9kvY3+pUun2A0Z8Vtun/Nv6YoQ==",
             "cpu": [
                 "x64"
             ],
@@ -786,9 +786,9 @@
             }
         },
         "node_modules/@oxlint/binding-freebsd-x64": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-freebsd-x64/-/binding-freebsd-x64-1.86.0.tgz",
-            "integrity": "sha512-yTQ7QSOlNfQsrfbeVweTiegQJLKPjUKgXp/JpGiFzza6Hp29S9LAoH77TM3L0RjK39iQRZB5lk5iq2t241Mfag==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-freebsd-x64/-/binding-freebsd-x64-1.88.0.tgz",
+            "integrity": "sha512-xTOdYOIqCufgIj0knvxu86FBfovP6QBiD7ngNva01gb8xPQCD5gXkE5APGczH35zStim1O3zqvFbLQmY85xXRg==",
             "cpu": [
                 "x64"
             ],
@@ -803,9 +803,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm-gnueabihf": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.86.0.tgz",
-            "integrity": "sha512-QYJGy0E2Tv8GAayyBIeHFTwQb8u+zrvrOYrifuDGZDr9ad5XsDhiMScpZymhS9fwWjqrgG2ZUwT4vpY0ISqp4Q==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.88.0.tgz",
+            "integrity": "sha512-BLadtw88NdYJBrAtC1dYzrPfSP2d5zgx6iuZycdD0YmZBJ2Nqbit9Z4PSaIb6gxK25dweArGMPbOmq/0ugwUPg==",
             "cpu": [
                 "arm"
             ],
@@ -820,9 +820,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm-musleabihf": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-1.86.0.tgz",
-            "integrity": "sha512-oQo83CafLT8p3qh0AGkN0tSUIh5Hm63mfDsoqUmBQUBnSZLNBAbyRaAftfGY5a0cKZ34dG6jAtMYgcY5kZqt5g==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-1.88.0.tgz",
+            "integrity": "sha512-wILSczl/DaZsCcf7j7tvNbssp8hxEHIJxrv4j7+JjI3TAL1U/JTWbeUtoJJC/vo8+2hkTmHLYoKJjmiNbijdXw==",
             "cpu": [
                 "arm"
             ],
@@ -837,9 +837,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm64-gnu": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.86.0.tgz",
-            "integrity": "sha512-EM6wy5c2UM12qPb7iDJDBAZvHyfEJGH6iosFgaFiaRZpirz99//EHcUyD2KAskz07x1TULuiAtsojf4nvWWksw==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.88.0.tgz",
+            "integrity": "sha512-jutT2Hy8JCuZuMwIFHo2HtyxfOfBJHyQxlBHBK1SL9W2f8n/WhjAP0FnDMz9d/mjhv9+QA0mx5AdQ9fDjsrFFg==",
             "cpu": [
                 "arm64"
             ],
@@ -857,9 +857,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm64-musl": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.86.0.tgz",
-            "integrity": "sha512-vCiUQb9ZNzZalxYRU4mlZwUqT5f+c7Sk9DwUOplWHtik3Dl4r3DVnUB5tBeRuTAUe6MUVCTylNW7TkkN8J1oTw==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.88.0.tgz",
+            "integrity": "sha512-8N8iGV9hh4Lkeuq7QsEkjoXNRRflqR1G2qyoGYXcA0k5qllrdqmfylKEXyHIVERxqNDyMO4StqDQ0uLxXcBQAg==",
             "cpu": [
                 "arm64"
             ],
@@ -877,9 +877,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-ppc64-gnu": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.86.0.tgz",
-            "integrity": "sha512-T0AzE89yjTYmOhB/hb6i+rWTpe2mYt+xiguBhs9DEPIJTZ1H8OYqsE4VxJHHw2Wlq8Mztwvp2P8NV87ZOuhPRw==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.88.0.tgz",
+            "integrity": "sha512-5ydcQt3znNQ/rGEWYRvpS2cK9+T18P2VYgnyJ+eloEAwi9YUmsXy5VGrRqNWIK6qzWwHGnEE3ojVqqQNo+f0hA==",
             "cpu": [
                 "ppc64"
             ],
@@ -897,9 +897,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-riscv64-gnu": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-1.86.0.tgz",
-            "integrity": "sha512-s49r0K2f5Oc7fJoMUO1WkdhYK5Ob79uYRwWQ/XNoGysaOq3RUGmGUbHSuXiyydTTA+P9xEdDEnnlZVXiaSJhlw==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-1.88.0.tgz",
+            "integrity": "sha512-iGx0uvFT54b/5DPJdEBCxYIrVB3v0uTy+JhRh3CyEp8/22BXDkG8rffkFwREdLsdj9mOrPbJYVOZw8ipcBuzjw==",
             "cpu": [
                 "riscv64"
             ],
@@ -917,9 +917,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-riscv64-musl": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-1.86.0.tgz",
-            "integrity": "sha512-JIa2tYR8ayb3nvcMSZzn4O/xTy13S7MHllu7cBD+B5qDQXXSRy/Vwk1aNpiTjZmBJGwKCHOy/NvnY5Xcwg27uQ==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-1.88.0.tgz",
+            "integrity": "sha512-Wt47mKMWelVjRjuR7BCFxXkB0m79K1sTEbqMHRWciKUgo5iv7sWsF4RXSOyFYHD9zerNrkRZblnN273rhwOA1Q==",
             "cpu": [
                 "riscv64"
             ],
@@ -937,9 +937,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-s390x-gnu": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.86.0.tgz",
-            "integrity": "sha512-XwXMyBsAuWZkhZU74UNcfQKr1CJJAKnS80dZzOnjl6A4fKcf91IjFgidegQugMHA5SN8ulwDXEDV1yPntjXgQQ==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.88.0.tgz",
+            "integrity": "sha512-g3L12KCS4+1gtUt3RbJ4F+Yxx4LNmmZLEPfhd8rAHEJjJk2lAgNfnjGoP/phJyhG5WS6VbNYbJtadJelNfvTMA==",
             "cpu": [
                 "s390x"
             ],
@@ -957,9 +957,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-x64-gnu": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.86.0.tgz",
-            "integrity": "sha512-C1WjukSyMnr66b+w1/tV8RFVv6d9v0MzDf4p9IxVXknqgmTHBgZh1pccN1eHzFr0b9Tbb3OXoPsAAdAuHAQfeA==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.88.0.tgz",
+            "integrity": "sha512-og/XHVDOD9ZJgRiZkT9DgzQd4sr+JZW7e4l17Q/jVMZiIbeEd4uIu9iAoUbTF1gIvVZoRc4QDOxyVUvQGp4WHg==",
             "cpu": [
                 "x64"
             ],
@@ -977,9 +977,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-x64-musl": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-musl/-/binding-linux-x64-musl-1.86.0.tgz",
-            "integrity": "sha512-ap6KLmvC38c6MdYzsIh25cXQupqYvjd37tMNftzrX1DCtkX1Gcf2B+S2B17dD4lKa5c5gJog7DQJyDo82PBKyw==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-musl/-/binding-linux-x64-musl-1.88.0.tgz",
+            "integrity": "sha512-EmhBsp+xuKb6YbZNEMLBo80Xw71AZOIm18do8ni/GLX/Lw1XzNhVYpbxO1KasYtoAvrGtCOdCPULRlIE0bPbTQ==",
             "cpu": [
                 "x64"
             ],
@@ -997,9 +997,9 @@
             }
         },
         "node_modules/@oxlint/binding-openharmony-arm64": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-openharmony-arm64/-/binding-openharmony-arm64-1.86.0.tgz",
-            "integrity": "sha512-996Q9w/2GLwNyy5Djs39Jt09aFlr4b7TPhoj7dvo5FHmcyiF68nPz73HNc5UAYKIYeK+M9JzPQ4Wg1r1dXvP6A==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-openharmony-arm64/-/binding-openharmony-arm64-1.88.0.tgz",
+            "integrity": "sha512-DBUcx/KwYdg1DAz+G01P/GFv512J04EsZadbHptx2FTpWT/MWRg21ZToNHt9pnsfQRBQ3et/g+vqzbvrdAVbuA==",
             "cpu": [
                 "arm64"
             ],
@@ -1014,9 +1014,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-arm64-msvc": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.86.0.tgz",
-            "integrity": "sha512-9uTCHYTknNkug5+46ViSoUMuOuGWK61D87QnblU6CXaWKJC630Z7dbls61vdHxya/cR2ycQZ6Mm6ckgF6Cag5g==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.88.0.tgz",
+            "integrity": "sha512-xeVd0n4XG5HvynxfYvXi6uB+JvZbVZataowPS8cYpMbYg9mwE4sSyElFQd4LVJFifq8bRLDSR18XgEildmcXAg==",
             "cpu": [
                 "arm64"
             ],
@@ -1031,9 +1031,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-ia32-msvc": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-1.86.0.tgz",
-            "integrity": "sha512-a47ga7EKVfMU8rO0i1m3mGwfNRj3FhQyt1d/ukO/E9u1HHF3KpR3tyb3VhuJBGEVPF8uR4exSyHUyx7xbE+uxw==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-1.88.0.tgz",
+            "integrity": "sha512-MA6iOw//amleaz2mVMsZrA7NHlEexjTrhIxSMFCXQi6IUuQO+3Od00GZhr2iCYw6RFzMW36jkKK/WHBXMsoQAw==",
             "cpu": [
                 "ia32"
             ],
@@ -1048,9 +1048,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-x64-msvc": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.86.0.tgz",
-            "integrity": "sha512-az4dzifCRzES1crwu6pDFXzJTIanrdxXFL9TbiJWrx9LKcuacbR83aPvxDA1LKLNswi/RoqitC7Afcflhu3zBQ==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.88.0.tgz",
+            "integrity": "sha512-3Sz6rVWe8Dy+ufsXurFN1GX2dX43F/lQMSLelK9gFjiba7nHvLlqlhR5cHlWVnCpSqUY1hN9pyCX9XToe6ve6g==",
             "cpu": [
                 "x64"
             ],
@@ -2036,9 +2036,9 @@
             "license": "MIT"
         },
         "node_modules/@rolldown/binding-android-arm-eabi": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm-eabi/-/binding-android-arm-eabi-1.2.14.tgz",
-            "integrity": "sha512-aWR+XKH9+rW7m5fWq/5360J3mHycrx/o6xZM2DQFdJnTMdyP7/WzxPjhtLbVWdKo2y612/4U1bWqb3HQhiF7vg==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm-eabi/-/binding-android-arm-eabi-1.2.15.tgz",
+            "integrity": "sha512-aLcgK9gIJ3YRvrrtfSBbRa27F5WrpiTaPulnFpsHPxpUHgFlSgnU4854MHwoRGEBhfRJDWCS2WQ7lIjskE9Olw==",
             "cpu": [
                 "arm"
             ],
@@ -2053,9 +2053,9 @@
             }
         },
         "node_modules/@rolldown/binding-android-arm64": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm64/-/binding-android-arm64-1.2.14.tgz",
-            "integrity": "sha512-QiVxHofl6A8lQU7WAtOUY4QMVZXohxwz7WJJoeh8NBEUyKfIkMRKhYyq8az/1RypNiIXzNTtiS6KwHz0erxYRQ==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm64/-/binding-android-arm64-1.2.15.tgz",
+            "integrity": "sha512-xD7DdZCrbThKuxNg7ooQmvp07ys4J/pnSEMTG3/OdOWl6daC67m/Q4fL78sRHMxTH/N4fGUbYhcPM0MF5WFHkg==",
             "cpu": [
                 "arm64"
             ],
@@ -2070,9 +2070,9 @@
             }
         },
         "node_modules/@rolldown/binding-darwin-arm64": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-arm64/-/binding-darwin-arm64-1.2.14.tgz",
-            "integrity": "sha512-lTQOzHuBIooh3jIr5XINQkjPGEuGy+Dsy0meXDr6Sjty0b99kYgGh4uBC/8mJX1T0kC8d6S0aPP1Y+bHkh6aBw==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-arm64/-/binding-darwin-arm64-1.2.15.tgz",
+            "integrity": "sha512-m2WuQ6r0B4OTYxyPpNLtXaMRbRDUbG8YQV2Q3KTdSSK8Th6KHCnC8jVCJt8bvYeSB5WivkkNbc85mKadaSdOxA==",
             "cpu": [
                 "arm64"
             ],
@@ -2087,9 +2087,9 @@
             }
         },
         "node_modules/@rolldown/binding-darwin-x64": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-x64/-/binding-darwin-x64-1.2.14.tgz",
-            "integrity": "sha512-hyMKEGatjmBYCs/Q4sbIcL/GqpFEqsX3wc+HYVQ/85A4rxc1o7rPm4DUI4GV4k/h0ITddwFSGpqQunI14GXjTA==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-x64/-/binding-darwin-x64-1.2.15.tgz",
+            "integrity": "sha512-5RtnsHM36nodM9WbMy+zip0LGS/G+y5wro5RHrpOlr4ac24+1zSi9kiV2MP1myZeZ/ifEHfulQcWjnAXzc2C2A==",
             "cpu": [
                 "x64"
             ],
@@ -2104,9 +2104,9 @@
             }
         },
         "node_modules/@rolldown/binding-freebsd-x64": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-freebsd-x64/-/binding-freebsd-x64-1.2.14.tgz",
-            "integrity": "sha512-u371GbXoVXrEgP20PwzoGNOdAOqAMhzo19JzzY+V4YmmnC+DTOoqdbMu+O+54emM59Mik/UdrtWgcuEDKWRPKA==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-freebsd-x64/-/binding-freebsd-x64-1.2.15.tgz",
+            "integrity": "sha512-g3l09pyFqhu+135JKkbkwiKGQmwU5hUMUPJ4VdBADvuqR8d33L6H578rh8m7rtxbdp+VmX/+nzI7nvhSZlzpUQ==",
             "cpu": [
                 "x64"
             ],
@@ -2121,9 +2121,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-arm-gnueabihf": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.2.14.tgz",
-            "integrity": "sha512-BqwKsdZQf6EqVWr8fv2MrDYzAvOZ7+NYFSJESRGs87fkseEhs0TU9TXgRJTkZoRRkxTizyEg1LKUXfU3/78uqg==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.2.15.tgz",
+            "integrity": "sha512-nIe3VugI97nGQtspPxDqA4sXMUpeiocKIP/CqpY/u/vgbT+alX+cVxu1C/oVBPKg4feNTmYovE91v4DgXvXNwQ==",
             "cpu": [
                 "arm"
             ],
@@ -2138,9 +2138,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-arm64-gnu": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.2.14.tgz",
-            "integrity": "sha512-SD9kY8M009x/7s57Z1dgUVlP5+uYBgKQK0Tkr1WIWngrtUJmRCW1RJFMY7QDla2khXhmg2i5Io7MUjcmZNZ/KQ==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.2.15.tgz",
+            "integrity": "sha512-iTBjXx+B5QSvgI89lJfmqh4wTh8NabR1YZIIN3hNx4zSG0EVfVqkOvLulNpG4251pbd6/IAmZ/LefVk1Y4rPhw==",
             "cpu": [
                 "arm64"
             ],
@@ -2158,9 +2158,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-arm64-musl": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.2.14.tgz",
-            "integrity": "sha512-BJ2CL19M6uuWesMgnqJzgxoI+N+eV7b0A9O9vLV42y+gitC41fNa8KElau1tHVzuLWX5GzEuxMPhAO0tQXQMkg==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.2.15.tgz",
+            "integrity": "sha512-uN26XOnVR7rqQupG3V9oAG2EGGatWjcJHOeDOHUFCh4TBWmP2tHTFoVN13aYbwfm0aHqJAEmcwhAu6sooIjfqQ==",
             "cpu": [
                 "arm64"
             ],
@@ -2178,9 +2178,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-ppc64-gnu": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.2.14.tgz",
-            "integrity": "sha512-4+Kl8daPV8NDHaD7mfCcc1pRM+Qg7ab8DyMm5FG5WoZgv4h2i3KFN1CybYBNbQqmuYm7ftJLvmMI1eHYJ22S/Q==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.2.15.tgz",
+            "integrity": "sha512-9nWkcdd+H+XhaA3fQIwpHnKIrfx/PQ6rO0pivr78Og07tXlUlctBBJoEYLPfhTmCR/QxEVdn6uPjHV5SymPhdw==",
             "cpu": [
                 "ppc64"
             ],
@@ -2198,9 +2198,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-s390x-gnu": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.2.14.tgz",
-            "integrity": "sha512-V/h8ePq1fKDrmtFMz6xcCN3DKvuvMRrwwD1q0PkBeeo4DpK64biaKvqWGVxqCeYKqeRk7gE7/iKPxLCn08O97A==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.2.15.tgz",
+            "integrity": "sha512-Ggh0ciFjLwIusLSLz7LZYEaGdxOAUJXI+Qu5JCbhPJJHEt8vP+IjRATTJheiJsdzzTYgUiHUiw3X1Ea3ZpMBdA==",
             "cpu": [
                 "s390x"
             ],
@@ -2218,9 +2218,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-x64-gnu": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.2.14.tgz",
-            "integrity": "sha512-WxalXzgrLVpKC93xfpaJ3gCXUWzeCr+FRCbDVD2mUAy4L6Vo3lNVz0epUEUpxPWJkLNYUwM4OSIikv36OJ9mLg==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.2.15.tgz",
+            "integrity": "sha512-FHg60rS6DBePAYZ9X9F67x+JObFdmgn6tupA1C/a3B+CufFmTD4mX+e8M75tCiAO3foR/6xwVBI0KQiI7sn/rw==",
             "cpu": [
                 "x64"
             ],
@@ -2238,9 +2238,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-x64-musl": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-musl/-/binding-linux-x64-musl-1.2.14.tgz",
-            "integrity": "sha512-3G3tnAmTpdk9jO3GQtyHXqeFD2SlecfTws/Y3M2mmj9nMBwwuLT4kur8sZKeu7ENUHSpVO3cIsm5A52LEWWwlg==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-musl/-/binding-linux-x64-musl-1.2.15.tgz",
+            "integrity": "sha512-/cvV/7v5VGz/moiz0XKRj2dE8DzsKyhIu1KpOvJGPjRywg3yscON889UGvAe8zfiJLHup7VLjBduoGWi3HusWQ==",
             "cpu": [
                 "x64"
             ],
@@ -2258,9 +2258,9 @@
             }
         },
         "node_modules/@rolldown/binding-openharmony-arm64": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-openharmony-arm64/-/binding-openharmony-arm64-1.2.14.tgz",
-            "integrity": "sha512-qyr5XiNGxm2ytx17vvtcJ9nXn6v1gENETi503bJx3OGwZ1tSonj7BosxbMa/xeAfSl5iS9X6KjEWYXLu6v1L7Q==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-openharmony-arm64/-/binding-openharmony-arm64-1.2.15.tgz",
+            "integrity": "sha512-MyzC5Hrv/sm+Z7TSGKP/j8001RO2xQm1zOpCNVL4j0cY/VhBZviludA2YFQ7i4lH6ZAXxQm0lcMdBzM+99mE7w==",
             "cpu": [
                 "arm64"
             ],
@@ -2275,9 +2275,9 @@
             }
         },
         "node_modules/@rolldown/binding-win32-arm64-msvc": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.2.14.tgz",
-            "integrity": "sha512-oA4o5o0S2yB199YyYXDzKUv1Z56Rc+mgOjwm7Z/vJ9Z8igiDPYvoOuDyo6g7AK/ZaF09nPhDKVnGBcYHO11GXA==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.2.15.tgz",
+            "integrity": "sha512-+PgYiS+AH5omy6L45ZLxybasauJaj3M8buoT83D+nzPmCayXlxUV9hydhciCKVyIg0B/v0BtXPDE1uGqNwCPpg==",
             "cpu": [
                 "arm64"
             ],
@@ -2292,9 +2292,9 @@
             }
         },
         "node_modules/@rolldown/binding-win32-x64-msvc": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.2.14.tgz",
-            "integrity": "sha512-9mE94bf2GZUaR/fUSXCMpBoWkctu421Mi0ORpm4zqfbkjKep7RxzPFa5etcGs5h+2KApoWBOA/hAJa/7saGgEQ==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.2.15.tgz",
+            "integrity": "sha512-HFZd2QNQYn1JbIi+Hpd7H+r/lkWxcfIu28nirZ6eCn2LafuvmExMlb/P96Sfx5tf7pPArw39IdhmCF8vmV+NhQ==",
             "cpu": [
                 "x64"
             ],
@@ -3242,14 +3242,14 @@
             }
         },
         "node_modules/@vitest/mocker": {
-            "version": "5.0.4",
-            "resolved": "https://registry.npmjs.org/@vitest/mocker/-/mocker-5.0.4.tgz",
-            "integrity": "sha512-tqAlrYWce4iUxhr3ncNohejtCTOcHeE8XWrSNZY3OhPoDn01yeGv+gnaBy64ATp7o6pb03eIbBAjzmibpc9vIQ==",
+            "version": "5.0.5",
+            "resolved": "https://registry.npmjs.org/@vitest/mocker/-/mocker-5.0.5.tgz",
+            "integrity": "sha512-xLL3lkDegJZw+MGoGaCCsFayDZthGgpAtr3Vziyfc4p7xH89K7KRPcRBBh/kEYm0Aqkt5DtTmkYpBtRV/FrHZg==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
                 "@jridgewell/trace-mapping": "0.3.31",
-                "@vitest/spy": "5.0.4",
+                "@vitest/spy": "5.0.5",
                 "estree-walker": "^3.0.3",
                 "magic-string": "^1.4.3"
             },
@@ -3280,9 +3280,9 @@
             }
         },
         "node_modules/@vitest/spy": {
-            "version": "5.0.4",
-            "resolved": "https://registry.npmjs.org/@vitest/spy/-/spy-5.0.4.tgz",
-            "integrity": "sha512-MZKk/gSkm2q+ICobMxCpH1mA+cCAWm8WV7UhxlqGjq/sJ3AGc1BqFOs5CRVXxH78wQtme9q/NAAgBquj4AcyMw==",
+            "version": "5.0.5",
+            "resolved": "https://registry.npmjs.org/@vitest/spy/-/spy-5.0.5.tgz",
+            "integrity": "sha512-lwJRExuH417257Q5wv9QYugN9IMJkoxcrKrYxGPQkBzl7wlNpTUxD/5yNX4ESKVUIShKPgkGchYPFMWOOk0wzw==",
             "dev": true,
             "license": "MIT",
             "funding": {
@@ -3442,9 +3442,9 @@
             "license": "MIT"
         },
         "node_modules/baseline-browser-mapping": {
-            "version": "2.11.28",
-            "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.28.tgz",
-            "integrity": "sha512-br0LOmjJqr6Rt4AEkadbcNf67Zpo7EPwKsWbjnRrJIa1QYFHQBqM4C7F2WTbV8ahTEcg1Eo+Y0aWjjORInYFyA==",
+            "version": "2.11.30",
+            "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.30.tgz",
+            "integrity": "sha512-YJs6Pz17RMNv8HoyKREtCY38E3BV1nPkWVmIb+XN1uHC1Vqt3KZCH/uJH9ZKRoiKb/icZ6tvehyee6RZNbFfRA==",
             "dev": true,
             "license": "Apache-2.0",
             "bin": {
@@ -3474,9 +3474,9 @@
             }
         },
         "node_modules/browserslist": {
-            "version": "4.29.3",
-            "resolved": "https://registry.npmjs.org/browserslist/-/browserslist-4.29.3.tgz",
-            "integrity": "sha512-1R4kiYKXGViqEN0CnoDrXc1StD9niAwu+j2dukWzrD4bJgsD4lDmEp0CRbc6E/vYJIfTHwPmwyaKtVSudICdPA==",
+            "version": "4.29.4",
+            "resolved": "https://registry.npmjs.org/browserslist/-/browserslist-4.29.4.tgz",
+            "integrity": "sha512-2TcbbiwXEq+N0kD36tykpCfyyQigUXmuwNQbnPp4Xk4PX9JOqVIKjJlIDjpH7uY6tmRGoAd+apeT1p60T8wsdA==",
             "dev": true,
             "funding": [
                 {
@@ -3494,11 +3494,11 @@
             ],
             "license": "MIT",
             "dependencies": {
-                "baseline-browser-mapping": "^2.11.26",
-                "caniuse-lite": "^1.0.30001813",
-                "electron-to-chromium": "^1.5.439",
-                "node-releases": "^2.0.57",
-                "update-browserslist-db": "^1.3.3"
+                "baseline-browser-mapping": "^2.11.29",
+                "caniuse-lite": "^1.0.30001816",
+                "electron-to-chromium": "^1.5.459",
+                "node-releases": "^2.0.59",
+                "update-browserslist-db": "^1.3.4"
             },
             "bin": {
                 "browserslist": "cli.js"
@@ -3544,9 +3544,9 @@
             "license": "MIT"
         },
         "node_modules/caniuse-lite": {
-            "version": "1.0.30001816",
-            "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001816.tgz",
-            "integrity": "sha512-+8Yx7BXCoqk6IF8yTicjfUR6D/ldJzdlsodlEOiOSPmhK844WIgk67/zIQaGAOxNkZyyvBlrRFnLvqKIoqbAFw==",
+            "version": "1.0.30001819",
+            "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001819.tgz",
+            "integrity": "sha512-LFUqIIAwpzsIuevnKnsR9qnStBcgzPShTX61lBwN9uFkkf8o8zLiebEjbW8AYtZiF+1YKDWfdt/pWDtMuG8Xwg==",
             "dev": true,
             "funding": [
                 {
@@ -3850,9 +3850,9 @@
             }
         },
         "node_modules/electron-to-chromium": {
-            "version": "1.5.456",
-            "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.456.tgz",
-            "integrity": "sha512-8hboqI6xesozteFb8aa7OGknvxUtTeRJLz0FoePysUEh/oWbddykIGdgpEJRbPRg/nIMfBf2DFos+H2MtvJl2A==",
+            "version": "1.5.463",
+            "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.463.tgz",
+            "integrity": "sha512-nVWNU6ltFjopvOdD44J4zoBkgO0M+WZiFKKFV7EjebOH9z0KNphk6bCEjplXtJofL21ARIuuwWOCsFkBVklm6w==",
             "dev": true,
             "license": "ISC"
         },
@@ -3981,9 +3981,9 @@
             "license": "MIT"
         },
         "node_modules/fast-uri": {
-            "version": "3.1.8",
-            "resolved": "https://registry.npmjs.org/fast-uri/-/fast-uri-3.1.8.tgz",
-            "integrity": "sha512-GZMtZUTNRpOVIECoXwLNZS5xUGE+mVNbTB8h/7Rwh2TFWcBQiPzTgyZi05BF9UMZKkLJv8XBRJTlU7zg8+ZfMg==",
+            "version": "3.1.9",
+            "resolved": "https://registry.npmjs.org/fast-uri/-/fast-uri-3.1.9.tgz",
+            "integrity": "sha512-hS/0Wt3Ya043oKXs0sIxrMpKQITXhMLIrVAKKXi4gozGC9v7YRWVnXIZzjNPTO02M9BdxLCWqK1yRXgNziVyJQ==",
             "devOptional": true,
             "funding": [
                 {
@@ -4030,13 +4030,13 @@
             }
         },
         "node_modules/framer-motion": {
-            "version": "13.5.1",
-            "resolved": "https://registry.npmjs.org/framer-motion/-/framer-motion-13.5.1.tgz",
-            "integrity": "sha512-HeWOaeHD3kyTSIEMT6+nw7fBn4saIfxxabZyAITbycAl4xr1kzGJKIvGt/OWghSlvIA9qTnZ1zTGelHAe6S8DA==",
+            "version": "14.6.0",
+            "resolved": "https://registry.npmjs.org/framer-motion/-/framer-motion-14.6.0.tgz",
+            "integrity": "sha512-MzBgZxGgoHPfSLEXmo4o5XlZvb+nVRFdHtGjVhm6LMIEJKTt/8hNO023euL5mYyzc8llV/hQTfjnN68tNRHalw==",
             "license": "MIT",
             "dependencies": {
-                "motion-dom": "13.5.1",
-                "motion-utils": "13.5.0",
+                "motion-dom": "14.6.0",
+                "motion-utils": "14.6.0",
                 "tslib": "^2.4.0"
             },
             "peerDependencies": {
@@ -4132,9 +4132,9 @@
             "license": "MIT"
         },
         "node_modules/i18next": {
-            "version": "26.4.5",
-            "resolved": "https://registry.npmjs.org/i18next/-/i18next-26.4.5.tgz",
-            "integrity": "sha512-CY9xqbWNQ+eLGDhFX3eNl1kDO1amJixszVKjC4Nd0tvfxUFLKqarN0VUHRt+2b88U7bkNIhnL84dRKQ5mFI+fg==",
+            "version": "26.5.5",
+            "resolved": "https://registry.npmjs.org/i18next/-/i18next-26.5.5.tgz",
+            "integrity": "sha512-txdaNOlnZCdiTMSlEzl5hUJU8TC9R4J/RCR1G7XrDPbWT2t3mR142QPz84ZuZeXDt3yq+9zmsdPiakxYtmp3fw==",
             "funding": [
                 {
                     "type": "individual",
@@ -4261,14 +4261,14 @@
             }
         },
         "node_modules/jsdom": {
-            "version": "30.1.2",
-            "resolved": "https://registry.npmjs.org/jsdom/-/jsdom-30.1.2.tgz",
-            "integrity": "sha512-0FFE/jE1rppmVfUrJUgxqXjcwolZYIGtAgj1pTussMhNZxIxi7W/PvfWaMNroGi2B36X1IKHbexpZ9DhkoOPiQ==",
+            "version": "30.1.3",
+            "resolved": "https://registry.npmjs.org/jsdom/-/jsdom-30.1.3.tgz",
+            "integrity": "sha512-hQMUPvRgN7KxsfIytDQji7bimuJeRQa6Qo5+iuiZQk5CafeRxLIA10/cG5YCBFNpD9RO3oqIiN4CO1Y44kxqXg==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
                 "@asamuzakjp/css-color": "^7.1.3",
-                "@asamuzakjp/dom-selector": "^9.2.4",
+                "@asamuzakjp/dom-selector": "^10.0.3",
                 "@bramus/specificity": "^2.4.2",
                 "@csstools/css-syntax-patches-for-csstree": "^1.1.15",
                 "@exodus/bytes": "^1.16.0",
@@ -4281,7 +4281,7 @@
                 "parse5": "^8.0.1",
                 "saxes": "^6.0.0",
                 "tough-cookie": "^6.0.2",
-                "undici": "^8.11.2",
+                "undici": "^8.12.1",
                 "w3c-xmlserializer": "^6.0.0",
                 "webidl-conversions": "^8.0.1",
                 "whatwg-mimetype": "^5.0.0",
@@ -4597,9 +4597,9 @@
             }
         },
         "node_modules/lucide-react": {
-            "version": "1.57.0",
-            "resolved": "https://registry.npmjs.org/lucide-react/-/lucide-react-1.57.0.tgz",
-            "integrity": "sha512-bXFZEucYhAzLD62Jse76AbTR6LiSLTn3Tqir2f1n8rZrWAdLodYy7jnRZSPIT89dRLk/IseMOUWG82wJtTyTTw==",
+            "version": "1.61.0",
+            "resolved": "https://registry.npmjs.org/lucide-react/-/lucide-react-1.61.0.tgz",
+            "integrity": "sha512-v2SQPPPNjnr+BlhL9Spuzmo5yR+hLkftfuE4E3jaxdNPgSH0hJKPcLJBP7yAta87jQNPsSERS59PJjCJ/CorBA==",
             "license": "ISC",
             "peerDependencies": {
                 "@types/react": "*",
@@ -4662,18 +4662,18 @@
             }
         },
         "node_modules/motion-dom": {
-            "version": "13.5.1",
-            "resolved": "https://registry.npmjs.org/motion-dom/-/motion-dom-13.5.1.tgz",
-            "integrity": "sha512-/7CVCD20Mz1KobktorpdgvowV0V41J7UxqE+qWS3GkSJqrRr5ft+2RloOYtEKv+wvBp3JaSFBclhxt4ja8ovHg==",
+            "version": "14.6.0",
+            "resolved": "https://registry.npmjs.org/motion-dom/-/motion-dom-14.6.0.tgz",
+            "integrity": "sha512-lIojTl9aYSPIkeOOSzBliy1nNvpdO3JtVzW2WgTXQlOP4ZMuJhtWO3fP7OD4TVFwlRucdvxlDSMkL+fEQnQ52A==",
             "license": "MIT",
             "dependencies": {
-                "motion-utils": "13.5.0"
+                "motion-utils": "14.6.0"
             }
         },
         "node_modules/motion-utils": {
-            "version": "13.5.0",
-            "resolved": "https://registry.npmjs.org/motion-utils/-/motion-utils-13.5.0.tgz",
-            "integrity": "sha512-Hqe/sqjIKliPZg8sVjWAkdySDPJNIeKH+euVkDOG8ri3DUUU7ZjndmHsGqEPz2iHpiyVaV5I22iguCMHU2he+Q==",
+            "version": "14.6.0",
+            "resolved": "https://registry.npmjs.org/motion-utils/-/motion-utils-14.6.0.tgz",
+            "integrity": "sha512-bZJo2AmQ2aOFkaato6VXrTbkPG0XhMzivWUWSaI59pxyllj8QMQUFZ84MYRQnPkK+7dr4KldyJwF2+RM0sdq/w==",
             "license": "MIT"
         },
         "node_modules/ms": {
@@ -4780,9 +4780,9 @@
             }
         },
         "node_modules/node-releases": {
-            "version": "2.0.58",
-            "resolved": "https://registry.npmjs.org/node-releases/-/node-releases-2.0.58.tgz",
-            "integrity": "sha512-BdiKAgbfRlvfMq/XzO/AF9NPmaA8a+YpLAyAFTVFBj3gARrAIfWvNq7Q7NE4se3KgFu0KkrvQMxTS0XVnsGzHg==",
+            "version": "2.0.60",
+            "resolved": "https://registry.npmjs.org/node-releases/-/node-releases-2.0.60.tgz",
+            "integrity": "sha512-OmO8+GM1JUZqXET720VrJCwkjUCXmCMQm0Z3UDDRbfNLHS4NEAvY60j5jiFv0tkKw2PNNlqOLhahVmwJIOLDIQ==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -4923,9 +4923,9 @@
             "license": "MIT"
         },
         "node_modules/oxlint": {
-            "version": "1.86.0",
-            "resolved": "https://registry.npmjs.org/oxlint/-/oxlint-1.86.0.tgz",
-            "integrity": "sha512-og0lhgvZfgGF//gOOmZXvtr+GmBbAGEnbEhv/QUg7UW2Wi4wHMnJbnMD+zuHgPdJxdklfgpPupdlAaAySyxrZg==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/oxlint/-/oxlint-1.88.0.tgz",
+            "integrity": "sha512-uIcFgw8BmqvFRGzH5+r7d2zJMEexwNSrEmM6WQNnGh3VkO0XYTEFoyxyNE6tjKMUib9Cue4XJA2DoWruO5D6aw==",
             "dev": true,
             "license": "MIT",
             "bin": {
@@ -4938,25 +4938,25 @@
                 "url": "https://github.com/sponsors/oxc-project"
             },
             "optionalDependencies": {
-                "@oxlint/binding-android-arm-eabi": "1.86.0",
-                "@oxlint/binding-android-arm64": "1.86.0",
-                "@oxlint/binding-darwin-arm64": "1.86.0",
-                "@oxlint/binding-darwin-x64": "1.86.0",
-                "@oxlint/binding-freebsd-x64": "1.86.0",
-                "@oxlint/binding-linux-arm-gnueabihf": "1.86.0",
-                "@oxlint/binding-linux-arm-musleabihf": "1.86.0",
-                "@oxlint/binding-linux-arm64-gnu": "1.86.0",
-                "@oxlint/binding-linux-arm64-musl": "1.86.0",
-                "@oxlint/binding-linux-ppc64-gnu": "1.86.0",
-                "@oxlint/binding-linux-riscv64-gnu": "1.86.0",
-                "@oxlint/binding-linux-riscv64-musl": "1.86.0",
-                "@oxlint/binding-linux-s390x-gnu": "1.86.0",
-                "@oxlint/binding-linux-x64-gnu": "1.86.0",
-                "@oxlint/binding-linux-x64-musl": "1.86.0",
-                "@oxlint/binding-openharmony-arm64": "1.86.0",
-                "@oxlint/binding-win32-arm64-msvc": "1.86.0",
-                "@oxlint/binding-win32-ia32-msvc": "1.86.0",
-                "@oxlint/binding-win32-x64-msvc": "1.86.0"
+                "@oxlint/binding-android-arm-eabi": "1.88.0",
+                "@oxlint/binding-android-arm64": "1.88.0",
+                "@oxlint/binding-darwin-arm64": "1.88.0",
+                "@oxlint/binding-darwin-x64": "1.88.0",
+                "@oxlint/binding-freebsd-x64": "1.88.0",
+                "@oxlint/binding-linux-arm-gnueabihf": "1.88.0",
+                "@oxlint/binding-linux-arm-musleabihf": "1.88.0",
+                "@oxlint/binding-linux-arm64-gnu": "1.88.0",
+                "@oxlint/binding-linux-arm64-musl": "1.88.0",
+                "@oxlint/binding-linux-ppc64-gnu": "1.88.0",
+                "@oxlint/binding-linux-riscv64-gnu": "1.88.0",
+                "@oxlint/binding-linux-riscv64-musl": "1.88.0",
+                "@oxlint/binding-linux-s390x-gnu": "1.88.0",
+                "@oxlint/binding-linux-x64-gnu": "1.88.0",
+                "@oxlint/binding-linux-x64-musl": "1.88.0",
+                "@oxlint/binding-openharmony-arm64": "1.88.0",
+                "@oxlint/binding-win32-arm64-msvc": "1.88.0",
+                "@oxlint/binding-win32-ia32-msvc": "1.88.0",
+                "@oxlint/binding-win32-x64-msvc": "1.88.0"
             },
             "peerDependencies": {
                 "oxlint-tsgolint": ">=7.0.2003",
@@ -5033,14 +5033,14 @@
             }
         },
         "node_modules/pkg-types": {
-            "version": "2.3.3",
-            "resolved": "https://registry.npmjs.org/pkg-types/-/pkg-types-2.3.3.tgz",
-            "integrity": "sha512-j/lCFdcppV0JxWpCEITdbDltBxPP6cHT+yNJ6Go2OgoSA9518X847X9z0p6LtA4Nc16+eQzCZjRrWanTGvHJ5w==",
+            "version": "2.4.0",
+            "resolved": "https://registry.npmjs.org/pkg-types/-/pkg-types-2.4.0.tgz",
+            "integrity": "sha512-07Fys7iVx0X6TcviMOgogM1Lk33ZyqOezMnU79S+kffWqwolG/5W9V8EgQSeYCIfFTYVgssRbnH630Oa2+soBA==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
                 "confbox": "^0.3.1",
-                "exsolve": "^1.1.1",
+                "exsolve": "^1.1.3",
                 "pathe": "^2.0.3"
             }
         },
@@ -5081,9 +5081,9 @@
             }
         },
         "node_modules/postcss": {
-            "version": "8.5.28",
-            "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.28.tgz",
-            "integrity": "sha512-RRuzqDtt5Y9h3quz5hWhK+TPnsmVs6WwSU6LkJMeY4HstUEDuYTG8UJSdawMRzmzAtV+KEoG8N3Qg2qLy5vM/A==",
+            "version": "8.5.30",
+            "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.30.tgz",
+            "integrity": "sha512-zkd+e9S1AQHhmaBKye9zlFHWjOwVgqXl1q3ECYy8561K7qxR2cREf/STLskulBFd78k6AOFeA+ff1TtEzk9bAA==",
             "funding": [
                 {
                     "type": "opencollective",
@@ -5100,9 +5100,9 @@
             ],
             "license": "MIT",
             "dependencies": {
-                "nanoid": "^3.3.18",
+                "nanoid": "^3.3.20",
                 "picocolors": "^1.1.1",
-                "source-map-js": "^1.2.1"
+                "source-map-js": "^1.2.2"
             },
             "engines": {
                 "node": "^10 || ^12 || >=14"
@@ -5315,9 +5315,9 @@
             }
         },
         "node_modules/react-i18next": {
-            "version": "17.0.16",
-            "resolved": "https://registry.npmjs.org/react-i18next/-/react-i18next-17.0.16.tgz",
-            "integrity": "sha512-7uImVD9hG5yUOaP5KHVied1x0A004Di/KU031ULR35Ma+9e9H5GdnNZHgQEIByyAz+IAXBkRDTedNVzjPUH8ZA==",
+            "version": "17.1.2",
+            "resolved": "https://registry.npmjs.org/react-i18next/-/react-i18next-17.1.2.tgz",
+            "integrity": "sha512-v/dCmObvAI/4yj1rlcsiKn08BDfaJ/MZxQAkbILssfm3K0zglRAj+DQ5uJjhKyLrxDiCfw9Ay5PXAeiE7Y6LCQ==",
             "license": "MIT",
             "dependencies": {
                 "@babel/runtime": "^7.29.7",
@@ -5510,13 +5510,13 @@
             }
         },
         "node_modules/rolldown": {
-            "version": "1.2.14",
-            "resolved": "https://registry.npmjs.org/rolldown/-/rolldown-1.2.14.tgz",
-            "integrity": "sha512-eTBTTqMR6uHKLgcUqpJP8ntzDI6V4LYA8negAMBEI7gkgVvOdrx6VsvS2Ym+83KhOPdLCHWJu0w7UQFJZhHKNw==",
+            "version": "1.2.15",
+            "resolved": "https://registry.npmjs.org/rolldown/-/rolldown-1.2.15.tgz",
+            "integrity": "sha512-6odND+fel5zVw3I4Yc2e69gvguDnX0CAAGiNDZSq4ik5WUcaLrkD2GLuog0XcODbor31hZ5ayEMgVDno+KPV5g==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@oxc-project/types": "=0.154.0",
+                "@oxc-project/types": "=0.155.0",
                 "@rolldown/pluginutils": "^1.0.0"
             },
             "bin": {
@@ -5526,21 +5526,21 @@
                 "node": "^20.19.0 || >=22.12.0"
             },
             "optionalDependencies": {
-                "@rolldown/binding-android-arm-eabi": "1.2.14",
-                "@rolldown/binding-android-arm64": "1.2.14",
-                "@rolldown/binding-darwin-arm64": "1.2.14",
-                "@rolldown/binding-darwin-x64": "1.2.14",
-                "@rolldown/binding-freebsd-x64": "1.2.14",
-                "@rolldown/binding-linux-arm-gnueabihf": "1.2.14",
-                "@rolldown/binding-linux-arm64-gnu": "1.2.14",
-                "@rolldown/binding-linux-arm64-musl": "1.2.14",
-                "@rolldown/binding-linux-ppc64-gnu": "1.2.14",
-                "@rolldown/binding-linux-s390x-gnu": "1.2.14",
-                "@rolldown/binding-linux-x64-gnu": "1.2.14",
-                "@rolldown/binding-linux-x64-musl": "1.2.14",
-                "@rolldown/binding-openharmony-arm64": "1.2.14",
-                "@rolldown/binding-win32-arm64-msvc": "1.2.14",
-                "@rolldown/binding-win32-x64-msvc": "1.2.14"
+                "@rolldown/binding-android-arm-eabi": "1.2.15",
+                "@rolldown/binding-android-arm64": "1.2.15",
+                "@rolldown/binding-darwin-arm64": "1.2.15",
+                "@rolldown/binding-darwin-x64": "1.2.15",
+                "@rolldown/binding-freebsd-x64": "1.2.15",
+                "@rolldown/binding-linux-arm-gnueabihf": "1.2.15",
+                "@rolldown/binding-linux-arm64-gnu": "1.2.15",
+                "@rolldown/binding-linux-arm64-musl": "1.2.15",
+                "@rolldown/binding-linux-ppc64-gnu": "1.2.15",
+                "@rolldown/binding-linux-s390x-gnu": "1.2.15",
+                "@rolldown/binding-linux-x64-gnu": "1.2.15",
+                "@rolldown/binding-linux-x64-musl": "1.2.15",
+                "@rolldown/binding-openharmony-arm64": "1.2.15",
+                "@rolldown/binding-win32-arm64-msvc": "1.2.15",
+                "@rolldown/binding-win32-x64-msvc": "1.2.15"
             }
         },
         "node_modules/saxes": {
@@ -5919,22 +5919,22 @@
             }
         },
         "node_modules/tldts": {
-            "version": "7.4.18",
-            "resolved": "https://registry.npmjs.org/tldts/-/tldts-7.4.18.tgz",
-            "integrity": "sha512-somxA8xKAUzlAxl0TX/jMSYIbRNFIVGnI96pVGJPeMc5BsHmfVXn6mOJT6U++ELnl04eGfzpfcEuZe8WiASkXg==",
+            "version": "7.4.19",
+            "resolved": "https://registry.npmjs.org/tldts/-/tldts-7.4.19.tgz",
+            "integrity": "sha512-48dH6aSpQnpbzDUc4vIQZ1VjB8tkK+e8c1yx05/SZK+rkssgjEOlxDd/yU8/a4vGYQ9vRgJr9dwMq9TJ0b3X2Q==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "tldts-core": "^7.4.18"
+                "tldts-core": "^7.4.19"
             },
             "bin": {
                 "tldts": "bin/cli.js"
             }
         },
         "node_modules/tldts-core": {
-            "version": "7.4.18",
-            "resolved": "https://registry.npmjs.org/tldts-core/-/tldts-core-7.4.18.tgz",
-            "integrity": "sha512-KI2PKvCmvQI/xD6ypPqkU0i7oxNXR/O58RLRaHR4svsgVUQ2JE/XC8BtMbG6PSehD27I8sZJRcC1ASnCy6lp3g==",
+            "version": "7.4.19",
+            "resolved": "https://registry.npmjs.org/tldts-core/-/tldts-core-7.4.19.tgz",
+            "integrity": "sha512-goNXV6Ho9TIOfpJZanTd6CKG5DyYgYAL+k+22T0SLh8l6+KHIfBUPFuePuSZv05UttIaaLmI9tb7TmGIdK5AkQ==",
             "dev": true,
             "license": "MIT"
         },
@@ -6022,9 +6022,9 @@
             }
         },
         "node_modules/undici": {
-            "version": "8.12.1",
-            "resolved": "https://registry.npmjs.org/undici/-/undici-8.12.1.tgz",
-            "integrity": "sha512-usz3OVQBeh1LxNn0DzU0voLXMgn5CU/WUdpBsY6Ti5afNao+vTkmn4H/NxoXolc10cOqe2+YIG0Hspq2rsl64w==",
+            "version": "8.12.3",
+            "resolved": "https://registry.npmjs.org/undici/-/undici-8.12.3.tgz",
+            "integrity": "sha512-+fdndUTwBP86cVjihTp21hZHo7d6oj1c/47XPA3lL8mM0XHs+C4EkcjmgRsFnFk2f/UONGDy9ItBItmXsLOQHw==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -6135,16 +6135,16 @@
             }
         },
         "node_modules/vite": {
-            "version": "8.3.4",
-            "resolved": "https://registry.npmjs.org/vite/-/vite-8.3.4.tgz",
-            "integrity": "sha512-IftLE8phJhdNRIGNEV4JCCvfNScoZQVfcXaN8TQropWGJtOHcu+iAB9pHcuGvmEb/kddw0LBe/jS8ztdC6xdiQ==",
+            "version": "8.3.5",
+            "resolved": "https://registry.npmjs.org/vite/-/vite-8.3.5.tgz",
+            "integrity": "sha512-z1YpjieJ9g0ebTmQpLBv/oq9E3F9EIlOe+7LahW8SrE3LTiG3udBRUXQOlYXP9b+IC2q2phHeVxj9xGlw34OEQ==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
                 "lightningcss": "^1.33.0",
                 "picomatch": "^4.0.7",
-                "postcss": "^8.5.29",
-                "rolldown": "~1.2.12",
+                "postcss": "^8.5.30",
+                "rolldown": "~1.2.14",
                 "tinyglobby": "^0.2.17"
             },
             "bin": {
@@ -6161,7 +6161,7 @@
             },
             "peerDependencies": {
                 "@types/node": "^20.19.0 || >=22.12.0",
-                "@vitejs/devtools": "^0.7.1",
+                "@vitejs/devtools": "^0.7.1 || ^0.8.0",
                 "esbuild": "^0.27.0 || ^0.28.0",
                 "jiti": ">=1.21.0",
                 "less": "^4.0.0",
@@ -6485,44 +6485,15 @@
                 "url": "https://opencollective.com/parcel"
             }
         },
-        "node_modules/vite/node_modules/postcss": {
-            "version": "8.5.30",
-            "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.30.tgz",
-            "integrity": "sha512-zkd+e9S1AQHhmaBKye9zlFHWjOwVgqXl1q3ECYy8561K7qxR2cREf/STLskulBFd78k6AOFeA+ff1TtEzk9bAA==",
-            "dev": true,
-            "funding": [
-                {
-                    "type": "opencollective",
-                    "url": "https://opencollective.com/postcss/"
-                },
-                {
-                    "type": "tidelift",
-                    "url": "https://tidelift.com/funding/github/npm/postcss"
-                },
-                {
-                    "type": "github",
-                    "url": "https://github.com/sponsors/ai"
-                }
-            ],
-            "license": "MIT",
-            "dependencies": {
-                "nanoid": "^3.3.20",
-                "picocolors": "^1.1.1",
-                "source-map-js": "^1.2.2"
-            },
-            "engines": {
-                "node": "^10 || ^12 || >=14"
-            }
-        },
         "node_modules/vitest": {
-            "version": "5.0.4",
-            "resolved": "https://registry.npmjs.org/vitest/-/vitest-5.0.4.tgz",
-            "integrity": "sha512-z0WxZRV2Sg48wF0FSgMq3TFG8JS38/Qr96vZVZdX6+Em9raQTvnXQvdTFJe2m3rfyJnEHeHQ/snceIdi8D1pVg==",
+            "version": "5.0.5",
+            "resolved": "https://registry.npmjs.org/vitest/-/vitest-5.0.5.tgz",
+            "integrity": "sha512-cPODOMF8YnkiiYtDdHo6n4wWmBrOBBbOIYH2d33M4l3CdNn72h+qMmO6uXffUN6A5AZFXNND/d+krS9mgkXRfg==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
                 "@types/chai": "^5.2.2",
-                "@vitest/mocker": "5.0.4",
+                "@vitest/mocker": "5.0.5",
                 "chai": "^6.3.0",
                 "es-module-lexer": "^2.3.2",
                 "expect-type": "^1.4.0",
@@ -6548,12 +6519,12 @@
                 "@edge-runtime/vm": "*",
                 "@opentelemetry/api": "^1.9.0",
                 "@types/node": "^22.0.0 || >=24.0.0",
-                "@vitest/browser-playwright": "5.0.4",
-                "@vitest/browser-preview": "5.0.4",
+                "@vitest/browser-playwright": "5.0.5",
+                "@vitest/browser-preview": "5.0.5",
                 "@vitest/browser-webdriverio": "^5.0.0-beta.5 || >=5.0.0",
-                "@vitest/coverage-istanbul": "5.0.4",
-                "@vitest/coverage-v8": "5.0.4",
-                "@vitest/ui": "5.0.4",
+                "@vitest/coverage-istanbul": "5.0.5",
+                "@vitest/coverage-v8": "5.0.5",
+                "@vitest/ui": "5.0.5",
                 "happy-dom": "*",
                 "jsdom": "*",
                 "vite": "^6.4.0 || ^7.0.0 || ^8.0.0"
@@ -6830,9 +6801,9 @@
             }
         },
         "node_modules/zustand": {
-            "version": "5.0.15",
-            "resolved": "https://registry.npmjs.org/zustand/-/zustand-5.0.15.tgz",
-            "integrity": "sha512-MpSEjRiBkA9crSYeOUH32rJC7SVqAbm0Fqcqge/bUi2PPoLcBWKOsG+C8mevmpr8TwXHBVkChbbJiyvkE+i/3A==",
+            "version": "5.0.16",
+            "resolved": "https://registry.npmjs.org/zustand/-/zustand-5.0.16.tgz",
+            "integrity": "sha512-Uv7e327ihlCfayfja3hDc0M64Upev1LWBKpRobdK4NyovDDPeeX4imWXc/wzC1yc6fkYPoAY/ncKVPAs2jrtQw==",
             "license": "MIT",
             "engines": {
                 "node": ">=12.20.0"
diff --git a/pkgs/by-name/ne/nezha-theme-admin/package.nix b/pkgs/by-name/ne/nezha-theme-admin/package.nix
index 53961c8e5563..ad2d8b3c10c5 100644
--- a/pkgs/by-name/ne/nezha-theme-admin/package.nix
+++ b/pkgs/by-name/ne/nezha-theme-admin/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "nezha-theme-admin";
-  version = "2.3.8";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "admin-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-imwUshw63OiFMEX/03zG7V+7nOxiXortk5LHsQ914Lk=";
+    hash = "sha256-0clBCOV5T734rmU3erZ7DHZpILP9I/zlMnEQdQ9jDA4=";
   };
 
   # TODO: Remove after upstream fixes resolved missing.
@@ -20,7 +20,7 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-YT94AeqTWQSfmIGNPaG0zpy2ZsD7zJ6sFTea+FRbop8=";
+  npmDepsHash = "sha256-pVTIKEhCgAa6UZKt0dJ1VlTKUvNMUjx4mqoeFZqJ1io=";
   npmPackFlags = [ "--ignore-scripts" ];
   npmBuildScript = "build-ignore-error";
 
