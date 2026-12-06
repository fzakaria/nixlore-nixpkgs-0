From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nezha-theme-admin: 2.7.1 -> 2.9.1
Date: Sun, 06 Dec 2026 06:03:04 +0000
Message-ID: <598215.patch.95c9c4254a5a@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215/commits/95c9c4254a5a535cce803350bbef42d2fab0e18f
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/nezha-theme-admin/package-lock.json    | 1107 ++++++++---------
 pkgs/by-name/ne/nezha-theme-admin/package.nix |    6 +-
 2 files changed, 555 insertions(+), 558 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-theme-admin/package-lock.json b/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
index 2abadfcc7d14..343c93e06501 100644
--- a/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
+++ b/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
@@ -8,7 +8,7 @@
             "name": "admin-frontend",
             "version": "0.0.0",
             "dependencies": {
-                "@hookform/resolvers": "^7.0.9",
+                "@hookform/resolvers": "^7.0.10",
                 "@radix-ui/react-alert-dialog": "^1.2.1",
                 "@radix-ui/react-avatar": "^1.3.1",
                 "@radix-ui/react-checkbox": "^1.4.1",
@@ -35,10 +35,10 @@
                 "copy-to-clipboard": "^4.0.2",
                 "date-fns": "^4.4.0",
                 "framer-motion": "^14.14.0",
-                "i18next": "^27.2.7",
+                "i18next": "^27.2.10",
                 "i18next-browser-languagedetector": "^8.3.1",
                 "jotai-zustand": "^0.6.0",
-                "lucide-react": "^1.79.0",
+                "lucide-react": "^1.85.0",
                 "luxon": "^3.7.2",
                 "next-themes": "^0.4.6",
                 "prettier-plugin-tailwindcss": "^0.8.1",
@@ -49,32 +49,32 @@
                 "react-i18next": "^18.0.3",
                 "react-router-dom": "^7.18.7",
                 "react-virtuoso": "^4.18.24",
-                "simple-icons": "^16.38.1",
+                "simple-icons": "^16.39.0",
                 "sonner": "^2.0.8",
                 "swr": "^2.5.1",
-                "tailwind-merge": "^3.7.1",
+                "tailwind-merge": "^3.7.3",
                 "tailwindcss-animate": "^1.0.7",
                 "vaul": "^1.1.2",
                 "zod": "^4.6.7",
                 "zustand": "^5.1.0"
             },
             "devDependencies": {
-                "@playwright/test": "^1.65.1",
+                "@playwright/test": "^1.65.2",
                 "@testing-library/dom": "^10.4.2",
                 "@testing-library/react": "^16.3.3",
-                "@types/node": "^26.6.7",
-                "@types/react": "^19.3.1",
+                "@types/node": "^26.6.11",
+                "@types/react": "^19.3.3",
                 "@types/react-dom": "^19.3.0",
                 "@vitejs/plugin-react": "^6.3.0",
-                "autoprefixer": "^10.7.0",
+                "autoprefixer": "^10.7.1",
                 "jsdom": "^31.0.1",
-                "oxlint": "1.95.0",
-                "postcss": "8.5.33",
+                "oxlint": "1.96.0",
+                "postcss": "8.5.34",
                 "swagger-typescript-api": "^13.15.0",
                 "tailwindcss": "4.3.5",
                 "typescript": "~7.0.2",
-                "vite": "^8.3.8",
-                "vitest": "^5.1.1"
+                "vite": "^8.4.0",
+                "vitest": "^5.1.2"
             }
         },
         "node_modules/@alloc/quick-lru": {
@@ -142,12 +142,12 @@
             }
         },
         "node_modules/@babel/code-frame": {
-            "version": "7.29.7",
-            "resolved": "https://registry.npmjs.org/@babel/code-frame/-/code-frame-7.29.7.tgz",
-            "integrity": "sha512-Aup7aUOfpbAUg2ROOJN6Iw5f9DMBlzu0mIkm/malLQFN/YQgO48wCj0Kxa3sEHJvPVFg7siR+qRInwXd2qhQKw==",
+            "version": "7.29.17",
+            "resolved": "https://registry.npmjs.org/@babel/code-frame/-/code-frame-7.29.17.tgz",
+            "integrity": "sha512-IdlVpcDeoDATtN2cfmnVk0A4XJKhu7SlpGuSaiOFdko09YC1MD07WokWUSEdw5R2o4o8VObX2LzViQW6VXnzkA==",
             "license": "MIT",
             "dependencies": {
-                "@babel/helper-validator-identifier": "^7.29.7",
+                "@babel/helper-validator-identifier": "^7.29.17",
                 "js-tokens": "^4.0.0",
                 "picocolors": "^1.1.1"
             },
@@ -156,13 +156,13 @@
             }
         },
         "node_modules/@babel/generator": {
-            "version": "7.29.16",
-            "resolved": "https://registry.npmjs.org/@babel/generator/-/generator-7.29.16.tgz",
-            "integrity": "sha512-yRtddtrcYdLJt0l70aP7usb2YpMHNXAdAvJW2hXdka5boR4vKMS/F5BTR5sULkbht9xPk/EKzbY2mCczMutZqQ==",
+            "version": "7.29.17",
+            "resolved": "https://registry.npmjs.org/@babel/generator/-/generator-7.29.17.tgz",
+            "integrity": "sha512-xjNUVINWex7s4U0vESYwa8ChCBnmvhCQ6nkAdnhM8WYPlhXvU9D9fPurOSYQLV4FwcNXacDkN/MWIPNHsTI2OA==",
             "license": "MIT",
             "dependencies": {
-                "@babel/parser": "^7.29.15",
-                "@babel/types": "^7.29.15",
+                "@babel/parser": "^7.29.17",
+                "@babel/types": "^7.29.17",
                 "@jridgewell/gen-mapping": "^0.3.12",
                 "@jridgewell/trace-mapping": "^0.3.28",
                 "jsesc": "^3.0.2"
@@ -172,39 +172,39 @@
             }
         },
         "node_modules/@babel/helper-globals": {
-            "version": "7.29.7",
-            "resolved": "https://registry.npmjs.org/@babel/helper-globals/-/helper-globals-7.29.7.tgz",
-            "integrity": "sha512-3nQVUAtvkKH9zahfWgw96Jc/uFOmjACE1kQz82E2lqWmHBgjzbNlsC22nuQTfahmWeQtTq5nQ/4Nnd2A1wj4zA==",
+            "version": "7.29.17",
+            "resolved": "https://registry.npmjs.org/@babel/helper-globals/-/helper-globals-7.29.17.tgz",
+            "integrity": "sha512-SeQUwFlH8hH1vjUmBFeqwxt6Nsjp01MKEZOtZPJ86lpA4GBdb/o0dShjC+Awf7v74/+84KIL1RiJ4TOJj6gU+A==",
             "license": "MIT",
             "engines": {
                 "node": ">=6.9.0"
             }
         },
         "node_modules/@babel/helper-string-parser": {
-            "version": "7.29.15",
-            "resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.29.15.tgz",
-            "integrity": "sha512-C2FuapQ2Kh1OnVHAoLi5rD3GBJ8COb9Q609T6HEpLqaBAo560PDP5OxBE5dCI/h951MBO/+bCUYU5SZ+8ZlV+w==",
+            "version": "7.29.17",
+            "resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.29.17.tgz",
+            "integrity": "sha512-iY5lvqFhfgMXp4o4zWads4NvQZXizBxzCoADPOgFMcMwk1XefAdBJbc9i1y94aflY57lokjOjRTa3AOOW9R7BQ==",
             "license": "MIT",
             "engines": {
                 "node": ">=6.9.0"
             }
         },
         "node_modules/@babel/helper-validator-identifier": {
-            "version": "7.29.7",
-            "resolved": "https://registry.npmjs.org/@babel/helper-validator-identifier/-/helper-validator-identifier-7.29.7.tgz",
-            "integrity": "sha512-qehxGkRj55h/ff8EMaJ+cYhyaKlHIxqYDn682wQD7RNp9UujOQsHog2uS0r2vzr4pW+sXf90NeeayjcNaX3fFg==",
+            "version": "7.29.17",
+            "resolved": "https://registry.npmjs.org/@babel/helper-validator-identifier/-/helper-validator-identifier-7.29.17.tgz",
+            "integrity": "sha512-AG+olLB+teKhkQ2WYJeaZqJwNLjtWTz1waQIP/tEYITzVzpdHLP7IXx2c/bH2JTsNCgvWlkqdCv91xcb8lul8Q==",
             "license": "MIT",
             "engines": {
                 "node": ">=6.9.0"
             }
         },
         "node_modules/@babel/parser": {
-            "version": "7.29.15",
-            "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.15.tgz",
-            "integrity": "sha512-RpKWyisHoP81twtSCgmE02iU0RnPcq1DN5bBEbpUePrjA9Q3wXhufnCJrrayPpoZieqFh3zyZQqwtSK0gGccRA==",
+            "version": "7.29.17",
+            "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.17.tgz",
+            "integrity": "sha512-I+0olVqWMm9bimQJc/5B3jn1nivNDXtnMtDVs07XdHzZLcWa2N/mlCTPmAsQg95QcKoXSuFD2Yz4fwdtoyk7DQ==",
             "license": "MIT",
             "dependencies": {
-                "@babel/types": "^7.29.15"
+                "@babel/types": "^7.29.17"
             },
             "bin": {
                 "parser": "bin/babel-parser.js"
@@ -214,40 +214,40 @@
             }
         },
         "node_modules/@babel/runtime": {
-            "version": "7.29.16",
-            "resolved": "https://registry.npmjs.org/@babel/runtime/-/runtime-7.29.16.tgz",
-            "integrity": "sha512-LKBjGopxrQE0aFucNL69OyyyF143MOWUULEOftU3oCgyD35Sy84UUpVnt/sNvTb7ZmCyALSt7om+fojlW35zYQ==",
+            "version": "7.29.17",
+            "resolved": "https://registry.npmjs.org/@babel/runtime/-/runtime-7.29.17.tgz",
+            "integrity": "sha512-CvlZdpED5dsu21yK0DfpXksJWt1zeW09lY49hp7P9cA5Qedx/QkwEs1PfluSJjijH9i94oT9LmtgGWlPY8ISzw==",
             "license": "MIT",
             "engines": {
                 "node": ">=6.9.0"
             }
         },
         "node_modules/@babel/template": {
-            "version": "7.29.7",
-            "resolved": "https://registry.npmjs.org/@babel/template/-/template-7.29.7.tgz",
-            "integrity": "sha512-puq+Gf35oI24FeN11LkoUQFqv9uwNeWpxXZi/Ji3rRIoKAzKnxRaZ+Gkj0vKS9ZCiTESfng1N9LyOyXvo+m+Gg==",
+            "version": "7.29.17",
+            "resolved": "https://registry.npmjs.org/@babel/template/-/template-7.29.17.tgz",
+            "integrity": "sha512-D4nOLKOzIBwn7/Z78h3UPEwzFObmPVTukBJ9+63BijgMVeLj6mQ77FJb6YCZ4QBo6VjAk/yj4QnpKusTcBy6vA==",
             "license": "MIT",
             "dependencies": {
-                "@babel/code-frame": "^7.29.7",
-                "@babel/parser": "^7.29.7",
-                "@babel/types": "^7.29.7"
+                "@babel/code-frame": "^7.29.17",
+                "@babel/parser": "^7.29.17",
+                "@babel/types": "^7.29.17"
             },
             "engines": {
                 "node": ">=6.9.0"
             }
         },
         "node_modules/@babel/traverse": {
-            "version": "7.29.16",
-            "resolved": "https://registry.npmjs.org/@babel/traverse/-/traverse-7.29.16.tgz",
-            "integrity": "sha512-a16ah9dTLOLUq5BL7NElJ7keefg/276vgfTfExDf1PizddYboqRnQXDTooVPb0VArIqrKe8KLlghnTxlZFEZtQ==",
+            "version": "7.29.17",
+            "resolved": "https://registry.npmjs.org/@babel/traverse/-/traverse-7.29.17.tgz",
+            "integrity": "sha512-q+CnfQcmNfDdOUARkt9FWtdR0HPOCcyQBj1Z7l2SOpFIfUB/XI3dXS0B5UOlZWwQCun80xVhgcv4ip6w128u9g==",
             "license": "MIT",
             "dependencies": {
-                "@babel/code-frame": "^7.29.7",
-                "@babel/generator": "^7.29.16",
-                "@babel/helper-globals": "^7.29.7",
-                "@babel/parser": "^7.29.15",
-                "@babel/template": "^7.29.7",
-                "@babel/types": "^7.29.15",
+                "@babel/code-frame": "^7.29.17",
+                "@babel/generator": "^7.29.17",
+                "@babel/helper-globals": "^7.29.17",
+                "@babel/parser": "^7.29.17",
+                "@babel/template": "^7.29.17",
+                "@babel/types": "^7.29.17",
                 "debug": "^4.3.1"
             },
             "engines": {
@@ -255,13 +255,13 @@
             }
         },
         "node_modules/@babel/types": {
-            "version": "7.29.15",
-            "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.29.15.tgz",
-            "integrity": "sha512-/XKpKDakL//LZ66bq1XsZOswuqeI5MZqPLDu18o3XdkU1fNJ7bdPtzgnc4ZNS+bBGHV0FJG8jjb8SwcC3nNVQQ==",
+            "version": "7.29.17",
+            "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.29.17.tgz",
+            "integrity": "sha512-kzo3lZUbI0gARA4QvhmOTH/aws2SrZ880ECQRIjPPSrdfBM0bZCkj1U7UN2fB0GNeXayqCiLVXa2+1jAhn377Q==",
             "license": "MIT",
             "dependencies": {
-                "@babel/helper-string-parser": "^7.29.15",
-                "@babel/helper-validator-identifier": "^7.29.7"
+                "@babel/helper-string-parser": "^7.29.17",
+                "@babel/helper-validator-identifier": "^7.29.17"
             },
             "engines": {
                 "node": ">=6.9.0"
@@ -367,9 +367,9 @@
             "license": "MIT"
         },
         "node_modules/@hookform/resolvers": {
-            "version": "7.0.9",
-            "resolved": "https://registry.npmjs.org/@hookform/resolvers/-/resolvers-7.0.9.tgz",
-            "integrity": "sha512-Ir3c/wEDz3+bryCwavOP4i930LIAqBugJalnipVZnAR5zC2yGieRMHVLs1D5PxzJBwCmQB4WVAvNlo5HJMa2WQ==",
+            "version": "7.0.12",
+            "resolved": "https://registry.npmjs.org/@hookform/resolvers/-/resolvers-7.0.12.tgz",
+            "integrity": "sha512-2sEml326+/Ha5OuiqXQOfpTxIAx2Y+FDhvgoI9cbiNjb6aWqBkj0KWnhP0DHuj5VoG/WXtNabWjykknfLCIy5Q==",
             "license": "MIT",
             "dependencies": {
                 "@standard-schema/utils": "^0.3.0"
@@ -534,9 +534,9 @@
             }
         },
         "node_modules/@oxlint/binding-android-arm-eabi": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm-eabi/-/binding-android-arm-eabi-1.95.0.tgz",
-            "integrity": "sha512-hJna6w3COWJjfMPxomjZL82klTdrITm56PEpCsfO/xMkzQw/fNtJWauQ/YEwQqVttj0L5vDIa8rCcuhfAE3L4w==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm-eabi/-/binding-android-arm-eabi-1.96.0.tgz",
+            "integrity": "sha512-SCINGNIfxMCeONnTjTQdm27XYY3zWv5olN/RIJmoTbMgphJ8JkZMeivswWqPdjwYpTAuskGNpHbevtECumuIxg==",
             "cpu": [
                 "arm"
             ],
@@ -551,9 +551,9 @@
             }
         },
         "node_modules/@oxlint/binding-android-arm64": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm64/-/binding-android-arm64-1.95.0.tgz",
-            "integrity": "sha512-uAIGZQ9uJVUeogeWOSboI3F7twOuM4mNuZcHXD9+LdYLcWp7J6kbtRUXJ6GVqcs5E0Cjb4emmSBK9FNrkGuhqQ==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm64/-/binding-android-arm64-1.96.0.tgz",
+            "integrity": "sha512-jmRRp4pThMoYheXzhDrEMOHMU6X0geGSzJznkF2xhE9l0aViXNBvZrWasR5WLc3FXlc0rQAtV/o9mH1wosXZGQ==",
             "cpu": [
                 "arm64"
             ],
@@ -568,9 +568,9 @@
             }
         },
         "node_modules/@oxlint/binding-darwin-arm64": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-arm64/-/binding-darwin-arm64-1.95.0.tgz",
-            "integrity": "sha512-Ogh1vfHO5vshKRop/He46r+WqC5BTqonYwhB4fp9e2gvOFvg1Xi6XsHTuM/lBSH85ZcaG+DS99EMAy9GcwDong==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-arm64/-/binding-darwin-arm64-1.96.0.tgz",
+            "integrity": "sha512-RxRoSJY2xa9/dKRzPv1rLn36OvaCwu7Qg9o+NhrSIP7FkLWackAkfbf+5bcgIC5H1r78sdWUvVAIDJKDdfkXPg==",
             "cpu": [
                 "arm64"
             ],
@@ -585,9 +585,9 @@
             }
         },
         "node_modules/@oxlint/binding-darwin-x64": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-x64/-/binding-darwin-x64-1.95.0.tgz",
-            "integrity": "sha512-kTrE1xfpQUBMMS50Ws6KY92N8OsJ8LE6JqxKqkHEY3KdsmguQ6kKVGSjzyt1HLwsSi0fQCvNRog8YRBBovD1AA==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-x64/-/binding-darwin-x64-1.96.0.tgz",
+            "integrity": "sha512-pokl9aeRHG0ke37GooIG/Jjd5bIFx9TDZ9//JkO0KDROJ3MIGz+KD9/hlq6siE40+auswpyaolZ4xNqzaX1VWw==",
             "cpu": [
                 "x64"
             ],
@@ -602,9 +602,9 @@
             }
         },
         "node_modules/@oxlint/binding-freebsd-x64": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-freebsd-x64/-/binding-freebsd-x64-1.95.0.tgz",
-            "integrity": "sha512-ho7E1VCInK0VnpneRaI1BEpe1ceJE8VjxP2O9THWdReV6bth1Q4+80kYVGGK47mHRyZ2NGztQZ2dWRo6j1lavA==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-freebsd-x64/-/binding-freebsd-x64-1.96.0.tgz",
+            "integrity": "sha512-zV8oqk0kzAFa8hsiBXz431E9DvYZuhIOveTKk7bgKmeYy1KixJ//iwdBMvD6+IGq0HAxxX2eCAbdzecC2Qsrpw==",
             "cpu": [
                 "x64"
             ],
@@ -619,9 +619,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm-gnueabihf": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.95.0.tgz",
-            "integrity": "sha512-94afnouMHcnHr/OtRh07gG5LehC9M0GjiSoik3xxTtrmq6cWxXOTAhYlBtxa67u/GlycbnHlDoGJfYlTshcr/w==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.96.0.tgz",
+            "integrity": "sha512-hT4CHT09eiWrwIikLjqiQrcjF1lASaRrJR4rGwXhHQcXC8Z5ohkDOy897tV/+UK/RkDvhtX3YOV3LGultcJTxg==",
             "cpu": [
                 "arm"
             ],
@@ -636,9 +636,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm-musleabihf": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-1.95.0.tgz",
-            "integrity": "sha512-LEeclqV1/fafxPgJWN21Bri6HBBBZpEFluq/ZH7Avvu9HjJh/XOn6WwogJqX9X7pG2aITZ2nRH39+sUKEQt2WA==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-1.96.0.tgz",
+            "integrity": "sha512-ro+mX13ijz/Z2IIstN3TnPjoOzMZmvvS6xj/RIkyWZJveU/W5WkuFkISb81M7dxVDywHNUUljs9kGXL+ZpCkAA==",
             "cpu": [
                 "arm"
             ],
@@ -653,9 +653,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm64-gnu": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.95.0.tgz",
-            "integrity": "sha512-EpXpEQKmgtkvc6RyU84LM1e3CrVDWQkgghVzf1hMGgwjBzgKAJ/QntHgnzmu5cNeLBfa7GPCY+gGXxEll8Adcg==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.96.0.tgz",
+            "integrity": "sha512-kpJqgwJ4xCzg0HiZr0IqPumqoskk7z9m+epDKC8cxuC6sS5GeX0u8XpuotC7BKto0htzq+AmpZ6/LPIqOJ2J2w==",
             "cpu": [
                 "arm64"
             ],
@@ -673,9 +673,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm64-musl": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.95.0.tgz",
-            "integrity": "sha512-+96Md8c2BAgFp8nWHrUrpqba87DoU+HVJYIun6qA+QKFoeNd3xAWq1JYE6da4nVli9GgwRpfncfRePcgmQQaIQ==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.96.0.tgz",
+            "integrity": "sha512-sPqrWFuk8IsDx5ftGQVCaxRfnR95b3aXFQrknHDsb0W6UGYkhmhU6ZcirV/9Etyf44dAYo3ZMyA30bRow1sz5w==",
             "cpu": [
                 "arm64"
             ],
@@ -693,9 +693,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-ppc64-gnu": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.95.0.tgz",
-            "integrity": "sha512-6yG99vsXct3Uv536w6Z1s03w2makRKnE0q3eJSmf+W/IwPmO56QLk8XUA6ebu/R5peCbJ67HmcWqACH+kg/6Bg==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.96.0.tgz",
+            "integrity": "sha512-41bcNpgz0TDw2bPseL18MWtiyxrkadp5XVqRPr3TmGSDO2NpXdrHQ3UbXOiSpi5Dko7H22iNg9kcl/q/TZrcWA==",
             "cpu": [
                 "ppc64"
             ],
@@ -713,9 +713,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-riscv64-gnu": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-1.95.0.tgz",
-            "integrity": "sha512-Eir0Z4ldh55AsQUqVDlLF4Pw3lSFXIdAl8ZNgU8tp/gTwT9JVCzWY0o3+ys9pCcpTN0vCqBwwuQfAUxzbIgvcQ==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-1.96.0.tgz",
+            "integrity": "sha512-XsuYByplvx4CjLwBTDNiWEB3Igk1NVgg0jqndZA9Op59ssCqO9PYZmg8af+GMOfrOtpdiFiGnogi0PfvCihGrg==",
             "cpu": [
                 "riscv64"
             ],
@@ -733,9 +733,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-riscv64-musl": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-1.95.0.tgz",
-            "integrity": "sha512-ceRx+K2WJ7C3tIv+XjZS28oAoZ7DY29ZcWChPdXG5M100phI72FRDYwGRlWZEeDfmkROnarLTMKnnrQAtsC42Q==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-1.96.0.tgz",
+            "integrity": "sha512-J+JcvoObB6gsi3TxaY8tu0gc2ZEcxYbKz7t0N85RurdEU1ubXHTJqKOe8D5aH3KPSmlT3+8f81UhVI4qF4WoUQ==",
             "cpu": [
                 "riscv64"
             ],
@@ -753,9 +753,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-s390x-gnu": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.95.0.tgz",
-            "integrity": "sha512-WbD3sM08ZDk2QE6060wK/omihQKbRm+LVzKIg4W5zNTbEhYJChciqX49UZuqW59RGF+wBUxzAup7egUIESTjUA==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.96.0.tgz",
+            "integrity": "sha512-wON5n7KlNpVWMhzYt9G3Ew2iuL6hHt0LV69dg51quv78mx7jOWFZp/+2ny2vARWl1542RRSip70hb7DAj2yy+Q==",
             "cpu": [
                 "s390x"
             ],
@@ -773,9 +773,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-x64-gnu": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.95.0.tgz",
-            "integrity": "sha512-F4ST2ZkFIiLL9OKyRCyC0KQQpwM5WIv0GTcMiZuYVa6xSRJHR05iVRqst+arOVudEPkhP47EnbuoC9UfVCYDyg==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.96.0.tgz",
+            "integrity": "sha512-AURdLIDjJvUK1XjWtnQI6TJs8F3SAQOFsDeL3QQChNwKAWbCZmT4jjflXMb6hjTY6NS1mnP1Z2sWz/yLI1BvTg==",
             "cpu": [
                 "x64"
             ],
@@ -793,9 +793,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-x64-musl": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-musl/-/binding-linux-x64-musl-1.95.0.tgz",
-            "integrity": "sha512-hEpYDZatpuxLrWlTlkwhHZ1e8QkL02aFS55BPQX1XA9iOd+yUEADGFF1iY6z+xkw6RkpzXFrtnDFe4/JNOLSRA==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-musl/-/binding-linux-x64-musl-1.96.0.tgz",
+            "integrity": "sha512-4+qtiKtCov+b8psbs4/O3nOtNh40bZN/QYxjjmOgV7OHmcD8rBwJqV4AeeXGZ/pSUCGNYGm1sQtiy4AAhJ5xqQ==",
             "cpu": [
                 "x64"
             ],
@@ -813,9 +813,9 @@
             }
         },
         "node_modules/@oxlint/binding-openharmony-arm64": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-openharmony-arm64/-/binding-openharmony-arm64-1.95.0.tgz",
-            "integrity": "sha512-+JwIH9/uLgQXfxBvOAKzvp616m5i0fBR5ELEBHm5D+++fStBZ+74T7YW4xBpX13zNU2blr52Swoe3GTF1JyqRg==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-openharmony-arm64/-/binding-openharmony-arm64-1.96.0.tgz",
+            "integrity": "sha512-eYZmZlTFgwz3c0+nLlZc+QdFTJJQ9B98vvLSk8LPJm+edhhiuLOe6jIUiLWwc52s95GKz5US05cAsVd8e5BzOA==",
             "cpu": [
                 "arm64"
             ],
@@ -830,9 +830,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-arm64-msvc": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.95.0.tgz",
-            "integrity": "sha512-pzJgcp3WkOSchukg5y5pn5mVIQ6P83RDI79YJ9gQZKed1pOgjhrmlc5AMizjuq6/P8VifhxzBsMqYI6LLjO2TA==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.96.0.tgz",
+            "integrity": "sha512-elsIvBZeDYDO3swjXGBh8kGrsVrlcDNv6X2+ASA7q02UPuAWjH5F8urTa2d32c+f7l9MFohMokdWZ82pV+oZ9Q==",
             "cpu": [
                 "arm64"
             ],
@@ -847,9 +847,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-ia32-msvc": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-1.95.0.tgz",
-            "integrity": "sha512-54MeQvLRXkJqF1nEFs7wb73SrnurZJQy9fVK4NdEwumNKVwyUUxpGHhvfDMIY2NqJZS7kz0pY9uVty5664Gt1Q==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-1.96.0.tgz",
+            "integrity": "sha512-Sl6tX5MdGZ886jSHmeg71ijhtsELauPl4ii4pfAtrQV3W7uj+v5QF1eAZB74KySWt6sdZuNDyjfhaKGaCf6NWA==",
             "cpu": [
                 "ia32"
             ],
@@ -864,9 +864,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-x64-msvc": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.95.0.tgz",
-            "integrity": "sha512-I/Fn+Fed1qzb1k2uRjMe2VRtRN1+ZObyU+E76B6v/Ul3Z6JdeAW5zBHSe0n5d8a0ZyU4iorzVy0Rw9LYgo3MSQ==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.96.0.tgz",
+            "integrity": "sha512-gLx6y/CsxfNZdfBfSLbVHB75AHDfV2/XdilDqPgh7oNRL6y72s75TCbMt500km+Mk5izFYNYXX8+LYR6U4n/zA==",
             "cpu": [
                 "x64"
             ],
@@ -881,13 +881,13 @@
             }
         },
         "node_modules/@playwright/test": {
-            "version": "1.65.1",
-            "resolved": "https://registry.npmjs.org/@playwright/test/-/test-1.65.1.tgz",
-            "integrity": "sha512-y+NCIRm2LvY4slUVWvGh1nujJ8RF/hEisIsq2mtUPgdQC4L701bq5hZGMhrpeXjACvwvO9tj5dJqhvM6TP9lbw==",
+            "version": "1.65.2",
+            "resolved": "https://registry.npmjs.org/@playwright/test/-/test-1.65.2.tgz",
+            "integrity": "sha512-YCNiTHPXCL7V3SOXfjAW27WcmwhqtInvsSbz8by1nRKZ7n6/GGgZfXtEx2ALLs+yUpiMptPFCT9V4HskTVw8Tg==",
             "dev": true,
             "license": "Apache-2.0",
             "dependencies": {
-                "playwright": "1.65.1"
+                "playwright": "1.65.2"
             },
             "bin": {
                 "playwright": "cli.js"
@@ -896,29 +896,38 @@
                 "node": ">=20"
             }
         },
+        "node_modules/@radix-ui/env-check": {
+            "version": "0.0.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/env-check/-/env-check-0.0.2.tgz",
+            "integrity": "sha512-5eEzhiA55VIUnlnNZJHIzfeieB5+5h6+RBwaIaX+29S3GDO/eSEBI1vPFGH1xIOFGgxhzuiaWbvEPBiYZvqkQQ==",
+            "license": "MIT"
+        },
         "node_modules/@radix-ui/number": {
-            "version": "1.1.3",
-            "resolved": "https://registry.npmjs.org/@radix-ui/number/-/number-1.1.3.tgz",
-            "integrity": "sha512-Road2bidD0uu/1BGDOWNdPI06g0lIRy6IF9GZcIrDK2KGItfor8IQwQa+yM2ERgHM1MmHxaxpTzk0/Jp42lNfA==",
+            "version": "1.1.4",
+            "resolved": "https://registry.npmjs.org/@radix-ui/number/-/number-1.1.4.tgz",
+            "integrity": "sha512-jw5iOP3QoEeAbZDl+DFotaEDZNkKZ5lB78wjt4kTzPljxQugm+V7itkre7yJUhUPZZ74SP9AXjDFasdA5mo/LQ==",
             "license": "MIT"
         },
         "node_modules/@radix-ui/primitive": {
-            "version": "1.2.0",
-            "resolved": "https://registry.npmjs.org/@radix-ui/primitive/-/primitive-1.2.0.tgz",
-            "integrity": "sha512-KABY+VMIRPJL+Vyzv/335FEhXXD/xDv8BMb1kl48/aXJZMH0LtHCTx5ga5RnxaEP3nZHtmTLf1P9vanmFX46bw==",
-            "license": "MIT"
+            "version": "1.2.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/primitive/-/primitive-1.2.1.tgz",
+            "integrity": "sha512-qvhGhQS6TNRAyaYT9nfZukkmGefcJm6zy37ODd1TERc1VKf3Lw8W9p8hTR6DhISzWcBlYAYeyYqudpBTHCcf+w==",
+            "license": "MIT",
+            "dependencies": {
+                "@radix-ui/env-check": "0.0.2"
+            }
         },
         "node_modules/@radix-ui/react-alert-dialog": {
-            "version": "1.2.1",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-alert-dialog/-/react-alert-dialog-1.2.1.tgz",
-            "integrity": "sha512-MWC4N7RY+qsbNrFNo7yQ9ZbdoZEW+B5DtpWxJfUnVCqcQxxqqg3qis3RMPTDbCNaTIdHJSn5XDkl9ZdVWXknLg==",
+            "version": "1.2.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-alert-dialog/-/react-alert-dialog-1.2.2.tgz",
+            "integrity": "sha512-V734gGkbea54C41t/+6lWB4HaKngQOUPfExhkAbtTsb5YLhnozuTnxmFYcIjypj45WReiy01qMwrSuc+P+JVLw==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-dialog": "1.3.1",
-                "@radix-ui/react-primitive": "2.2.0"
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-dialog": "1.3.2",
+                "@radix-ui/react-primitive": "2.2.1"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -936,12 +945,12 @@
             }
         },
         "node_modules/@radix-ui/react-arrow": {
-            "version": "1.1.17",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-arrow/-/react-arrow-1.1.17.tgz",
-            "integrity": "sha512-67jjcVvxjXCCStnTW3Z+M7jmaFMuMR7M2JgpDzH4w7JSRrikmzhjfYgP/09ECb8n7whnsgh1ifJ+Ie96qEj+pQ==",
+            "version": "1.1.18",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-arrow/-/react-arrow-1.1.18.tgz",
+            "integrity": "sha512-OzOUjPsdXXmOvnwzQzpOcKYS7hhB2WLNsC10lT4UIuWJpQBCTm3hZvwUOo9kzmW/lR1JZK5GxHmQyY5/+qhilg==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-primitive": "2.2.0"
+                "@radix-ui/react-primitive": "2.2.1"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -959,17 +968,18 @@
             }
         },
         "node_modules/@radix-ui/react-avatar": {
-            "version": "1.3.1",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-avatar/-/react-avatar-1.3.1.tgz",
-            "integrity": "sha512-ssZOkfQNkFpYVmCPQlr978xSaU7moSrGXdwg4j2Xs2WlGl/1KsSZtfpK+WnLnx0Rwll1BAh6oUrAy/uR31SBvQ==",
+            "version": "1.3.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-avatar/-/react-avatar-1.3.2.tgz",
+            "integrity": "sha512-JaUzXR0YDEmCzANWInwNjXl6RbGKbQ2Cb8NF3YOFEGC+oEiA+rle9cUfd4YVZH+0KRCBLjT62/U25xrdkyCRGg==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-use-callback-ref": "1.1.5",
-                "@radix-ui/react-use-is-hydrated": "0.1.3",
-                "@radix-ui/react-use-layout-effect": "1.1.4"
+                "@radix-ui/env-check": "0.0.2",
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-use-callback-ref": "1.1.6",
+                "@radix-ui/react-use-is-hydrated": "0.1.4",
+                "@radix-ui/react-use-layout-effect": "1.1.5"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -987,18 +997,18 @@
             }
         },
         "node_modules/@radix-ui/react-checkbox": {
-            "version": "1.4.1",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-checkbox/-/react-checkbox-1.4.1.tgz",
-            "integrity": "sha512-KWtwhh+98ML3seZ9vO9yRY2OwaQG90dCiDAxjpSNY2AaZ3Hik3B0dsk6m0ILywo/no3A9/SozadyPMNweVT8yw==",
+            "version": "1.4.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-checkbox/-/react-checkbox-1.4.2.tgz",
+            "integrity": "sha512-MjL0MQVClrQfLGfP/DyI3DVhnVTCtbA500NNSbglC1vYFXD+LzWkBC9K6Z4l/YSAYS6fca67yU0Pse5d9GBN1Q==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-presence": "1.1.11",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-use-controllable-state": "1.3.0",
-                "@radix-ui/react-use-size": "1.1.5"
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-presence": "1.1.12",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-use-controllable-state": "1.3.1",
+                "@radix-ui/react-use-size": "1.1.6"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1016,16 +1026,16 @@
             }
         },
         "node_modules/@radix-ui/react-collection": {
-            "version": "1.2.0",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-collection/-/react-collection-1.2.0.tgz",
-            "integrity": "sha512-+yiQzqcc7Sy7/5s0jrMCjpPRFB3538VNrXPWdTLZhE/SCfgEws4aI6lHWN/vvcnyhHndROWBzqmqB4QBrITZ9Q==",
+            "version": "1.2.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-collection/-/react-collection-1.2.1.tgz",
+            "integrity": "sha512-FQl4nWMLORoTV/5HHwRrzcjkKn7CRZUkp5a5mf3sRzI1CxSlSoz8yqoxEOvLbcCY+HhMFSu+pc3pOUz+bARuCA==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-slot": "1.5.0",
-                "@radix-ui/react-use-layout-effect": "1.1.4"
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-slot": "1.5.1",
+                "@radix-ui/react-use-layout-effect": "1.1.5"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1043,9 +1053,9 @@
             }
         },
         "node_modules/@radix-ui/react-compose-refs": {
-            "version": "1.1.5",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-compose-refs/-/react-compose-refs-1.1.5.tgz",
-            "integrity": "sha512-+48PbAAbq3didjJxa+OaWY2ZwgAKsNiRGyeHKszblZMQ+kcpd9pAaT11cMkGEie0vsOi3QdeTE6d5Fe3Gn61kA==",
+            "version": "1.1.6",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-compose-refs/-/react-compose-refs-1.1.6.tgz",
+            "integrity": "sha512-FtYCMA62EkojLYUyZ8NbSNbnsCrcv5S65KAFSLEcl+5Np+dOgeaDzd3IeYPpl4VOEy88sLLj+uOi6gJnYBsp1Q==",
             "license": "MIT",
             "peerDependencies": {
                 "@types/react": "*",
@@ -1058,9 +1068,9 @@
             }
         },
         "node_modules/@radix-ui/react-context": {
-            "version": "1.3.0",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-context/-/react-context-1.3.0.tgz",
-            "integrity": "sha512-v5AYEocMISkbJ+1fTXzZpiFv7NRr3D2WiYbLIKf+FkmJ8VkP6d503eV2n34MFussHXY1pcoq3yfJiQH77dc4Mg==",
+            "version": "1.3.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-context/-/react-context-1.3.1.tgz",
+            "integrity": "sha512-sl8so9aSh5OLy7C+v4OBAtAb4L1ZdFdGelEY4e3QwOF6zCIwioe+cS8Lbr/jU5dMTmItwXe/HQuoZl+PJvK6QA==",
             "license": "MIT",
             "peerDependencies": {
                 "@types/react": "*",
@@ -1073,25 +1083,25 @@
             }
         },
         "node_modules/@radix-ui/react-dialog": {
-            "version": "1.3.1",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-dialog/-/react-dialog-1.3.1.tgz",
-            "integrity": "sha512-+0E4qvVTwjAWra9sEhJ+9BTsvHE00zkUuNw1VGh7S+Gc13dfYk+S1PVQdchWDj+XYHhAai7Z7IpzXVDCGsDplg==",
-            "license": "MIT",
-            "dependencies": {
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-dismissable-layer": "1.2.1",
-                "@radix-ui/react-focus-guards": "1.2.0",
-                "@radix-ui/react-focus-scope": "1.3.1",
-                "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-portal": "1.2.0",
-                "@radix-ui/react-presence": "1.1.11",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-slot": "1.5.0",
-                "@radix-ui/react-use-controllable-state": "1.3.0",
-                "@radix-ui/react-use-layout-effect": "1.1.4",
-                "aria-hidden": "^1.2.4",
+            "version": "1.3.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-dialog/-/react-dialog-1.3.2.tgz",
+            "integrity": "sha512-P7sbVX38nlfQCg2flo2Szy0w6kOQ2mg5dT3IQLLhTDFwVInjar+e0vu6r/gXyp/AnOHSVCnHtQN+p0SXvQ8uow==",
+            "license": "MIT",
+            "dependencies": {
+                "@radix-ui/env-check": "0.0.2",
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-dismissable-layer": "1.2.2",
+                "@radix-ui/react-focus-guards": "1.2.1",
+                "@radix-ui/react-focus-scope": "1.3.2",
+                "@radix-ui/react-id": "1.1.5",
+                "@radix-ui/react-portal": "1.2.1",
+                "@radix-ui/react-presence": "1.1.12",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-slot": "1.5.1",
+                "@radix-ui/react-use-controllable-state": "1.3.1",
+                "@radix-ui/react-use-layout-effect": "1.1.5",
                 "react-remove-scroll": "^2.7.2"
             },
             "peerDependencies": {
@@ -1110,9 +1120,9 @@
             }
         },
         "node_modules/@radix-ui/react-direction": {
-            "version": "1.2.0",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-direction/-/react-direction-1.2.0.tgz",
-            "integrity": "sha512-FtRA52a/r+LKStFT+neLUm+8vSe7wbzkbQGGeU8ixFiwC8NU14Evoq9ATECqL3eGbcUzJR4fyfA4KkK/q6dfqg==",
+            "version": "1.2.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-direction/-/react-direction-1.2.1.tgz",
+            "integrity": "sha512-H4gUbUTFrZPVXgW1zUG3XasYO3L4gdyD5dgwARsinuo8kVUPOna6G8aGZBdfwJl4sq64Ncfans0PP69muLg5JQ==",
             "license": "MIT",
             "peerDependencies": {
                 "@types/react": "*",
@@ -1125,16 +1135,16 @@
             }
         },
         "node_modules/@radix-ui/react-dismissable-layer": {
-            "version": "1.2.1",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-dismissable-layer/-/react-dismissable-layer-1.2.1.tgz",
-            "integrity": "sha512-KIfDcAsx+oVylFZ4xryVKusJUrLLhTQmfnJW4kwk4Km5myvhHCrj04hnWWUC166+xD4DHdH8tQGylwYX1h6+Pg==",
+            "version": "1.2.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-dismissable-layer/-/react-dismissable-layer-1.2.2.tgz",
+            "integrity": "sha512-IwUx+CCfd8+WDlbeT6iEV+zUjYMLF+yB968N6PZHPjxYSwcT5c/zpRTXfe2sT7tx+puWfwH+q5+j2L7MecGh+w==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-use-callback-ref": "1.1.5",
-                "@radix-ui/react-use-effect-event": "0.0.5"
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-use-callback-ref": "1.1.6",
+                "@radix-ui/react-use-effect-event": "0.0.6"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1152,18 +1162,18 @@
             }
         },
         "node_modules/@radix-ui/react-dropdown-menu": {
-            "version": "2.2.1",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-dropdown-menu/-/react-dropdown-menu-2.2.1.tgz",
-            "integrity": "sha512-XsHcmYG2AcqnvTqrOXXWcMrhquEIlqucizuDH1MV/qMRW+DndpBCMvNeTRXOxqmG1H5j89M/+I0/34Zdd+zDcQ==",
+            "version": "2.2.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-dropdown-menu/-/react-dropdown-menu-2.2.2.tgz",
+            "integrity": "sha512-vCDqKjswUwC1FrPpkUicGztaZYVYEm4xGWrf8GzLlSmEqsv3Te2KXag7ji9u0LIrO9swkhmnlQKdQSIYE90N8w==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-menu": "2.2.1",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-use-controllable-state": "1.3.0"
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-id": "1.1.5",
+                "@radix-ui/react-menu": "2.2.2",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-use-controllable-state": "1.3.1"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1181,9 +1191,9 @@
             }
         },
         "node_modules/@radix-ui/react-focus-guards": {
-            "version": "1.2.0",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-focus-guards/-/react-focus-guards-1.2.0.tgz",
-            "integrity": "sha512-MPm5R0iRGUDrDnPNxmLBkv+X7pN4XKzt+MbWJEuJQsH3NFH4omrbpXpucyYCCKTSt+na/ZxGhEWQrWTZ0285cA==",
+            "version": "1.2.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-focus-guards/-/react-focus-guards-1.2.1.tgz",
+            "integrity": "sha512-wHJeQYs2Mj6eFjPjhRfwdXpPKri7L/sswF3MUaG+b4a2vyKSmLDx1BUxoY2RWX3c1pC8LkRI5Me1FlzvLTeZbQ==",
             "license": "MIT",
             "peerDependencies": {
                 "@types/react": "*",
@@ -1196,14 +1206,14 @@
             }
         },
         "node_modules/@radix-ui/react-focus-scope": {
-            "version": "1.3.1",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-focus-scope/-/react-focus-scope-1.3.1.tgz",
-            "integrity": "sha512-ugeMhbXt4y5S2T1GnIqbWDKEN962PDwnX1fN0eKOOgf5f63Dh2mn8F1FUySlgW0iF6GiVsRF32DzuDIWTUyQJg==",
+            "version": "1.3.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-focus-scope/-/react-focus-scope-1.3.2.tgz",
+            "integrity": "sha512-HomUhP0f2HbU90iqNq67b9911RupcesgymBObbtcbu2l7NoZELHcfcw4DTk3qU7lpTFIYB9M24qGxBywOwY/4g==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-use-callback-ref": "1.1.5"
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-use-callback-ref": "1.1.6"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1221,12 +1231,12 @@
             }
         },
         "node_modules/@radix-ui/react-id": {
-            "version": "1.1.4",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-id/-/react-id-1.1.4.tgz",
-            "integrity": "sha512-TMQp2llA+RYn7JcjnrMnz7wN4pcVttPZnRZo52PLQsoLVKzNlVwUeHmfePgTgRluXFvlD3GD5g5MOVVTJCO0qA==",
+            "version": "1.1.5",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-id/-/react-id-1.1.5.tgz",
+            "integrity": "sha512-BJKoH8TUAViemawpe7/YHAuG2fNXRnrBje/NX+wKkr91KA7sellVSF4YFAdHvbVimVlAlTqgC+x84tXhXzx+BA==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-use-layout-effect": "1.1.4"
+                "@radix-ui/react-use-layout-effect": "1.1.5"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1239,12 +1249,12 @@
             }
         },
         "node_modules/@radix-ui/react-label": {
-            "version": "2.1.17",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-label/-/react-label-2.1.17.tgz",
-            "integrity": "sha512-xmj7MN/drx1oUAXkfiFIvyDmGNUIN/omGobvA5oAoNqu9zO2MkISYGZOkBcqSzs/UZXXwV+/3ACRE7q7mGcmkA==",
+            "version": "2.1.18",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-label/-/react-label-2.1.18.tgz",
+            "integrity": "sha512-7b1yJjaGJ3qk0ifN6ZtmE2FP+26pS4wVoX0DyObfDlrXDOYa4KYLtffrKT0GDdp0JCFdkT9qqQHCVp8gey4Kdg==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-primitive": "2.2.0"
+                "@radix-ui/react-primitive": "2.2.1"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1262,28 +1272,27 @@
             }
         },
         "node_modules/@radix-ui/react-menu": {
-            "version": "2.2.1",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-menu/-/react-menu-2.2.1.tgz",
-            "integrity": "sha512-G34BsU90SBj5foYpz8pQqq/Q0Dlfyyl6KitWEfRwXC0QvfwhWNAwS49DWP2+rRJ0iwv20Z2Qx7Sk+T03bGo5JA==",
-            "license": "MIT",
-            "dependencies": {
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-collection": "1.2.0",
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-direction": "1.2.0",
-                "@radix-ui/react-dismissable-layer": "1.2.1",
-                "@radix-ui/react-focus-guards": "1.2.0",
-                "@radix-ui/react-focus-scope": "1.3.1",
-                "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-popper": "1.4.0",
-                "@radix-ui/react-portal": "1.2.0",
-                "@radix-ui/react-presence": "1.1.11",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-roving-focus": "1.2.1",
-                "@radix-ui/react-slot": "1.5.0",
-                "@radix-ui/react-use-callback-ref": "1.1.5",
-                "aria-hidden": "^1.2.4",
+            "version": "2.2.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-menu/-/react-menu-2.2.2.tgz",
+            "integrity": "sha512-I/hpWlsxNCggQoBGyUlXiB15V3JziqM3/DF8vK24cGWWpfyIy1mzXaAQIoy2N0tYzP4WK2PlNs36wCcveKkXRw==",
+            "license": "MIT",
+            "dependencies": {
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-collection": "1.2.1",
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-direction": "1.2.1",
+                "@radix-ui/react-dismissable-layer": "1.2.2",
+                "@radix-ui/react-focus-guards": "1.2.1",
+                "@radix-ui/react-focus-scope": "1.3.2",
+                "@radix-ui/react-id": "1.1.5",
+                "@radix-ui/react-popper": "1.4.1",
+                "@radix-ui/react-portal": "1.2.1",
+                "@radix-ui/react-presence": "1.1.12",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-roving-focus": "1.2.2",
+                "@radix-ui/react-slot": "1.5.1",
+                "@radix-ui/react-use-callback-ref": "1.1.6",
                 "react-remove-scroll": "^2.7.2"
             },
             "peerDependencies": {
@@ -1302,26 +1311,26 @@
             }
         },
         "node_modules/@radix-ui/react-navigation-menu": {
-            "version": "1.4.1",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-navigation-menu/-/react-navigation-menu-1.4.1.tgz",
-            "integrity": "sha512-XPPZjkeyCSMNNvt0FyDv/PUauG7Ow4GwHQ/XZSwW36F/TS7rR4HFTsXH8ewLnXTOLn3x96/pmTPNQIVoTX/86g==",
-            "license": "MIT",
-            "dependencies": {
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-collection": "1.2.0",
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-direction": "1.2.0",
-                "@radix-ui/react-dismissable-layer": "1.2.1",
-                "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-presence": "1.1.11",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-slot": "1.5.0",
-                "@radix-ui/react-use-callback-ref": "1.1.5",
-                "@radix-ui/react-use-controllable-state": "1.3.0",
-                "@radix-ui/react-use-layout-effect": "1.1.4",
-                "@radix-ui/react-use-previous": "1.1.4",
-                "@radix-ui/react-visually-hidden": "1.2.13"
+            "version": "1.4.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-navigation-menu/-/react-navigation-menu-1.4.2.tgz",
+            "integrity": "sha512-ThicpLv2XG6Z5rFDKpX3Da9P7Ca5MjcEObNt8cy3IdaJu+NLhUf4iNmwEmMOuUTg6SOqa8I5pPEcYM/++rsepw==",
+            "license": "MIT",
+            "dependencies": {
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-collection": "1.2.1",
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-direction": "1.2.1",
+                "@radix-ui/react-dismissable-layer": "1.2.2",
+                "@radix-ui/react-id": "1.1.5",
+                "@radix-ui/react-presence": "1.1.12",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-slot": "1.5.1",
+                "@radix-ui/react-use-callback-ref": "1.1.6",
+                "@radix-ui/react-use-controllable-state": "1.3.1",
+                "@radix-ui/react-use-layout-effect": "1.1.5",
+                "@radix-ui/react-use-previous": "1.1.5",
+                "@radix-ui/react-visually-hidden": "1.2.14"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1339,26 +1348,25 @@
             }
         },
         "node_modules/@radix-ui/react-popover": {
-            "version": "1.3.1",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-popover/-/react-popover-1.3.1.tgz",
-            "integrity": "sha512-ZNxvXRx5W2Wos4fXCXb5lpdqN0Z5chf+mStOUOTr4ik7d+62MRvoe9rzCA/eGNg36lxXqSrKEKmwuZEcUrIstw==",
-            "license": "MIT",
-            "dependencies": {
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-dismissable-layer": "1.2.1",
-                "@radix-ui/react-focus-guards": "1.2.0",
-                "@radix-ui/react-focus-scope": "1.3.1",
-                "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-popper": "1.4.0",
-                "@radix-ui/react-portal": "1.2.0",
-                "@radix-ui/react-presence": "1.1.11",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-slot": "1.5.0",
-                "@radix-ui/react-use-controllable-state": "1.3.0",
-                "@radix-ui/react-use-layout-effect": "1.1.4",
-                "aria-hidden": "^1.2.4",
+            "version": "1.3.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-popover/-/react-popover-1.3.2.tgz",
+            "integrity": "sha512-gVOBjWJMD0gWGELjGApyzff+EV5pqjLeL26xyEzl6T2GRwEK7LwNrYFmkJO82idGHpIJ+zAqaJNRTSMw5qmxSA==",
+            "license": "MIT",
+            "dependencies": {
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-dismissable-layer": "1.2.2",
+                "@radix-ui/react-focus-guards": "1.2.1",
+                "@radix-ui/react-focus-scope": "1.3.2",
+                "@radix-ui/react-id": "1.1.5",
+                "@radix-ui/react-popper": "1.4.1",
+                "@radix-ui/react-portal": "1.2.1",
+                "@radix-ui/react-presence": "1.1.12",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-slot": "1.5.1",
+                "@radix-ui/react-use-controllable-state": "1.3.1",
+                "@radix-ui/react-use-layout-effect": "1.1.5",
                 "react-remove-scroll": "^2.7.2"
             },
             "peerDependencies": {
@@ -1377,21 +1385,21 @@
             }
         },
         "node_modules/@radix-ui/react-popper": {
-            "version": "1.4.0",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-popper/-/react-popper-1.4.0.tgz",
-            "integrity": "sha512-yCWRvLeGv9Pz3+efwHqGPp70mZ56r3kfIgQVF56Oj2aAa4uP/Tb+IE59wNcc+758rctqbCKx4LbK8II/r7Bn0Q==",
+            "version": "1.4.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-popper/-/react-popper-1.4.1.tgz",
+            "integrity": "sha512-FWuNe9CnVN0KIfGZSqRdZX44D5my9zDEHiw73FcPJO94fef+k98GzMEwfP1pY0WpUJ85IProAwFUcJBp1PmV9w==",
             "license": "MIT",
             "dependencies": {
                 "@floating-ui/react-dom": "^2.0.0",
-                "@radix-ui/react-arrow": "1.1.17",
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-use-callback-ref": "1.1.5",
-                "@radix-ui/react-use-layout-effect": "1.1.4",
-                "@radix-ui/react-use-rect": "1.1.4",
-                "@radix-ui/react-use-size": "1.1.5",
-                "@radix-ui/rect": "1.1.3"
+                "@radix-ui/react-arrow": "1.1.18",
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-use-callback-ref": "1.1.6",
+                "@radix-ui/react-use-layout-effect": "1.1.5",
+                "@radix-ui/react-use-rect": "1.1.5",
+                "@radix-ui/react-use-size": "1.1.6",
+                "@radix-ui/rect": "1.1.4"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1409,13 +1417,13 @@
             }
         },
         "node_modules/@radix-ui/react-portal": {
-            "version": "1.2.0",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-portal/-/react-portal-1.2.0.tgz",
-            "integrity": "sha512-StX7xXnaRU41VvFtMm9zlhVGz8XF6GmWWTXftkQaY+tqVkbs/R9UmAp5mLzHHapk5hM9RMZQvO/3usyIP/g42g==",
+            "version": "1.2.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-portal/-/react-portal-1.2.1.tgz",
+            "integrity": "sha512-kLJQ65JOdrIIWMMzf3L17Ai9fe0O6F9+W5Fz5jpX9Bt5sx2Te4DSZ1hwkjs9gzFynCUQp7PpJQMp/DHUX02VLw==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-use-layout-effect": "1.1.4"
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-use-layout-effect": "1.1.5"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1433,12 +1441,12 @@
             }
         },
         "node_modules/@radix-ui/react-presence": {
-            "version": "1.1.11",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-presence/-/react-presence-1.1.11.tgz",
-            "integrity": "sha512-Z7/atlkab36Z8hm+V8zYc79r0W+tiOB1o0tun1By94JyadkekLQmtEAnBSP9XKXBNQsStoStS4+gX10JpS5akA==",
+            "version": "1.1.12",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-presence/-/react-presence-1.1.12.tgz",
+            "integrity": "sha512-1TAmaWjt7MgRDWGKSm5Iw8mld7CxMeZV6cR0Btff5+Jc7elXcWZuiyHaljWNMMcIsoUIjeWnMY0pB9xZbMNMfg==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-use-layout-effect": "1.1.4"
+                "@radix-ui/react-use-layout-effect": "1.1.5"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1456,12 +1464,12 @@
             }
         },
         "node_modules/@radix-ui/react-primitive": {
-            "version": "2.2.0",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-primitive/-/react-primitive-2.2.0.tgz",
-            "integrity": "sha512-HCTSPMNqv55Qk0IX4geJbpyXazmqulcimwuyjxTkKi29v+QZbG2Zho9BnbBq4YS2PF+KlNb2CXoLz66uUmblkg==",
+            "version": "2.2.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-primitive/-/react-primitive-2.2.1.tgz",
+            "integrity": "sha512-Sw+ipIMJ7xVkPaxzCUMklakKOMbxUIA1RCgVg4UhMnU9aRwBT78eevoRJAL9KwCC6wbuHcUu4Ay+nPsCwLYMoQ==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-slot": "1.5.0"
+                "@radix-ui/react-slot": "1.5.1"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1479,22 +1487,22 @@
             }
         },
         "node_modules/@radix-ui/react-roving-focus": {
-            "version": "1.2.1",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-roving-focus/-/react-roving-focus-1.2.1.tgz",
-            "integrity": "sha512-UwraORzVUeEPMclhO1p0vz0qI+TbdDLO9i+FiOqhJyHKwdpCRCck9yVEscUnAMIzCiuNoQa8D4A9bIpOPXGt6Q==",
-            "license": "MIT",
-            "dependencies": {
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-collection": "1.2.0",
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-direction": "1.2.0",
-                "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-use-callback-ref": "1.1.5",
-                "@radix-ui/react-use-controllable-state": "1.3.0",
-                "@radix-ui/react-use-is-hydrated": "0.1.3",
-                "@radix-ui/react-use-layout-effect": "1.1.4"
+            "version": "1.2.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-roving-focus/-/react-roving-focus-1.2.2.tgz",
+            "integrity": "sha512-Igmd/PJBV5ylq5zJbxOQ09vtQDpWuWUu/VFDKxjhavg/yivNzGWnSi20Ip53YQBqZOjQ26KjdgQuWTTRSsfLEg==",
+            "license": "MIT",
+            "dependencies": {
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-collection": "1.2.1",
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-direction": "1.2.1",
+                "@radix-ui/react-id": "1.1.5",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-use-callback-ref": "1.1.6",
+                "@radix-ui/react-use-controllable-state": "1.3.1",
+                "@radix-ui/react-use-is-hydrated": "0.1.4",
+                "@radix-ui/react-use-layout-effect": "1.1.5"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1512,21 +1520,22 @@
             }
         },
         "node_modules/@radix-ui/react-scroll-area": {
-            "version": "1.4.0",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-scroll-area/-/react-scroll-area-1.4.0.tgz",
-            "integrity": "sha512-CFrLqHNejWq5FhKAcj9V/WPGRsol76HBQto81NdOBVFEOqIEkJkKIJt0Z824A/9hHLCtoiR/Kw3euRgzXP2pxg==",
-            "license": "MIT",
-            "dependencies": {
-                "@radix-ui/number": "1.1.3",
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-direction": "1.2.0",
-                "@radix-ui/react-presence": "1.1.11",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-slot": "1.5.0",
-                "@radix-ui/react-use-callback-ref": "1.1.5",
-                "@radix-ui/react-use-layout-effect": "1.1.4"
+            "version": "1.4.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-scroll-area/-/react-scroll-area-1.4.1.tgz",
+            "integrity": "sha512-5wXqAnuYVLT+iHReBR52ppGAdPJTlBBDeQzbqrQnUZslyiQANaU/nIaJpBusNP87NSev/nuxc8SjB3mo5beI/A==",
+            "license": "MIT",
+            "dependencies": {
+                "@radix-ui/env-check": "0.0.2",
+                "@radix-ui/number": "1.1.4",
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-direction": "1.2.1",
+                "@radix-ui/react-presence": "1.1.12",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-slot": "1.5.1",
+                "@radix-ui/react-use-callback-ref": "1.1.6",
+                "@radix-ui/react-use-layout-effect": "1.1.5"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1544,31 +1553,30 @@
             }
         },
         "node_modules/@radix-ui/react-select": {
-            "version": "2.4.1",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-select/-/react-select-2.4.1.tgz",
-            "integrity": "sha512-888ZwW0Md6GyptuqYABRX9nLKgoYfcooCyBBvVaX5Jp3e+8Jp2i4Zo/Uy50Hm+Ysn2JfloQXstW4U36w8teVtg==",
-            "license": "MIT",
-            "dependencies": {
-                "@radix-ui/number": "1.1.3",
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-collection": "1.2.0",
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-direction": "1.2.0",
-                "@radix-ui/react-dismissable-layer": "1.2.1",
-                "@radix-ui/react-focus-guards": "1.2.0",
-                "@radix-ui/react-focus-scope": "1.3.1",
-                "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-popper": "1.4.0",
-                "@radix-ui/react-portal": "1.2.0",
-                "@radix-ui/react-presence": "1.1.11",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-slot": "1.5.0",
-                "@radix-ui/react-use-callback-ref": "1.1.5",
-                "@radix-ui/react-use-controllable-state": "1.3.0",
-                "@radix-ui/react-use-layout-effect": "1.1.4",
-                "@radix-ui/react-visually-hidden": "1.2.13",
-                "aria-hidden": "^1.2.4",
+            "version": "2.4.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-select/-/react-select-2.4.2.tgz",
+            "integrity": "sha512-Rm5ekEl2CrGf39Ont+Ijf6RYBByz0pzU4Bzqvn/ysAykOgQI3dgKrlsH5qhEUrG49VJZgnL07GqBaZEGRR3h+w==",
+            "license": "MIT",
+            "dependencies": {
+                "@radix-ui/number": "1.1.4",
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-collection": "1.2.1",
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-direction": "1.2.1",
+                "@radix-ui/react-dismissable-layer": "1.2.2",
+                "@radix-ui/react-focus-guards": "1.2.1",
+                "@radix-ui/react-focus-scope": "1.3.2",
+                "@radix-ui/react-id": "1.1.5",
+                "@radix-ui/react-popper": "1.4.1",
+                "@radix-ui/react-portal": "1.2.1",
+                "@radix-ui/react-presence": "1.1.12",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-slot": "1.5.1",
+                "@radix-ui/react-use-callback-ref": "1.1.6",
+                "@radix-ui/react-use-controllable-state": "1.3.1",
+                "@radix-ui/react-use-layout-effect": "1.1.5",
+                "@radix-ui/react-visually-hidden": "1.2.14",
                 "react-remove-scroll": "^2.7.2"
             },
             "peerDependencies": {
@@ -1587,12 +1595,12 @@
             }
         },
         "node_modules/@radix-ui/react-separator": {
-            "version": "1.2.0",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-separator/-/react-separator-1.2.0.tgz",
-            "integrity": "sha512-1jUAap0wZEqVP05Ou7kJgRxe/W+Qftng+rUNWGa0qkKbv9r5pWTG3E7a3ELKo2eJoHKMECnzuYrZpSyO1YgcYQ==",
+            "version": "1.2.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-separator/-/react-separator-1.2.1.tgz",
+            "integrity": "sha512-rU2XV0iGzXHYMwvSyJFgn7zi7JYHFAMnMAu1f28TQ9R5DKs0h52KVCHzxs0nkGs9UZB59I2/ZzfJ5P0hjJ2vrA==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-primitive": "2.2.0"
+                "@radix-ui/react-primitive": "2.2.1"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1610,12 +1618,12 @@
             }
         },
         "node_modules/@radix-ui/react-slot": {
-            "version": "1.5.0",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-slot/-/react-slot-1.5.0.tgz",
-            "integrity": "sha512-tyYd9ddPXAysAbdbD9eYxgwpCSv6f3PncqVSNKQFSR5lcJVLz3cb/pANDoYrLiHBpXv7skortyUgGUWsYuPPFQ==",
+            "version": "1.5.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-slot/-/react-slot-1.5.1.tgz",
+            "integrity": "sha512-En8Iba9ZpqaeYN/hNL9+KyuadNCfwTxwfuubEAuQd+F9/UA4SLegTKuPkLB39CreRdH9OqtBsduzb2R4TcMx7Q==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-compose-refs": "1.1.5"
+                "@radix-ui/react-compose-refs": "1.1.6"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1628,17 +1636,17 @@
             }
         },
         "node_modules/@radix-ui/react-switch": {
-            "version": "1.4.1",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-switch/-/react-switch-1.4.1.tgz",
-            "integrity": "sha512-NpBGwc40rY02ZmSvuyeKk0Bvc8ZsNeTMi4qHvJ+ZH4EiYCv0zIXEgdCW4bVdzgIUeP9xxbLJSxKOUfqITYNmkA==",
+            "version": "1.4.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-switch/-/react-switch-1.4.2.tgz",
+            "integrity": "sha512-5eCOc4prIquKMM3kXnPQ/tlpxdY+7wfKLvpfoOwg89v55JAgTYck5d1PaNMtOKEhRSzfoYCX/0/8MteAg+A2vQ==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-compose-refs": "1.1.5",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-use-controllable-state": "1.3.0",
-                "@radix-ui/react-use-size": "1.1.5"
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-compose-refs": "1.1.6",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-use-controllable-state": "1.3.1",
+                "@radix-ui/react-use-size": "1.1.6"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1656,19 +1664,19 @@
             }
         },
         "node_modules/@radix-ui/react-tabs": {
-            "version": "1.2.1",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-tabs/-/react-tabs-1.2.1.tgz",
-            "integrity": "sha512-hRoJlode+hg5ZNlR+3tkfkUliIybdTpD5lkAvHQ9yaXseGf7XVO9Ib2GPEIOuaJJbo7YWYbNpDDRfo8Dhf6/xA==",
+            "version": "1.2.2",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-tabs/-/react-tabs-1.2.2.tgz",
+            "integrity": "sha512-KRCfPxjcjs1f7cF/j5JGxl4XUyz7IVa+LILo1jWzxprOUkFq9zrpvQSRvUVKt96UqaphXObeYAyNL69xGyUblw==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-context": "1.3.0",
-                "@radix-ui/react-direction": "1.2.0",
-                "@radix-ui/react-id": "1.1.4",
-                "@radix-ui/react-presence": "1.1.11",
-                "@radix-ui/react-primitive": "2.2.0",
-                "@radix-ui/react-roving-focus": "1.2.1",
-                "@radix-ui/react-use-controllable-state": "1.3.0"
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-context": "1.3.1",
+                "@radix-ui/react-direction": "1.2.1",
+                "@radix-ui/react-id": "1.1.5",
+                "@radix-ui/react-presence": "1.1.12",
+                "@radix-ui/react-primitive": "2.2.1",
+                "@radix-ui/react-roving-focus": "1.2.2",
+                "@radix-ui/react-use-controllable-state": "1.3.1"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1686,12 +1694,12 @@
             }
         },
         "node_modules/@radix-ui/react-use-callback-ref": {
-            "version": "1.1.5",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-callback-ref/-/react-use-callback-ref-1.1.5.tgz",
-            "integrity": "sha512-Y5GBf4NKeADoXI1geiMlMuMoURT3k9MizzzKhGb/m55H94aGigZ01PIpkvsO6lML13BA6XYAXSJ6gza7vTn5nw==",
+            "version": "1.1.6",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-callback-ref/-/react-use-callback-ref-1.1.6.tgz",
+            "integrity": "sha512-4MAQsd3gimaumJ2KfhJNOGzAgnrv1k2Imww5m0PsjK47eh7bAAnXM8GhP+dGLbKnpTK+jSqJWlS4VWRPQH29Hw==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-use-layout-effect": "1.1.4"
+                "@radix-ui/react-use-layout-effect": "1.1.5"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1704,14 +1712,15 @@
             }
         },
         "node_modules/@radix-ui/react-use-controllable-state": {
-            "version": "1.3.0",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-controllable-state/-/react-use-controllable-state-1.3.0.tgz",
-            "integrity": "sha512-TAcBI7bw2ljYCbv4+zuTSd6zICu8pRt6SDN2vJ/Z06K2MXh6I9WYFe/A9ovlFDtR5HVHGm5iDxDoABm/++dbKg==",
+            "version": "1.3.1",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-controllable-state/-/react-use-controllable-state-1.3.1.tgz",
+            "integrity": "sha512-TP64CH8228fPvXk0HVh0OSm0IRyqNNh4vl4aNLZT7nO7sgiCSwPlkA5XbVRI9EGvcZJSGc5VulrMdJFjPUSkCg==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/primitive": "1.2.0",
-                "@radix-ui/react-use-effect-event": "0.0.5",
-                "@radix-ui/react-use-layout-effect": "1.1.4"
+                "@radix-ui/env-check": "0.0.2",
+                "@radix-ui/primitive": "1.2.1",
+                "@radix-ui/react-use-effect-event": "0.0.6",
+                "@radix-ui/react-use-layout-effect": "1.1.5"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1724,12 +1733,12 @@
             }
         },
         "node_modules/@radix-ui/react-use-effect-event": {
-            "version": "0.0.5",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-effect-event/-/react-use-effect-event-0.0.5.tgz",
-            "integrity": "sha512-7cshFL8HGS/7HEiHH+9kL9HBwp2sa9yX18Knwek6KYWmXwM7pegMgta2AXMQKI+rq3JnfSj9x8wYqFMTdG1Jgg==",
+            "version": "0.0.6",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-effect-event/-/react-use-effect-event-0.0.6.tgz",
+            "integrity": "sha512-gPMwQFi5Nt+CawSORQ+wTDHl36dGpy7LHcts/FS7xSbFcDPBPoFRWduHtIVngydVAerxo4xeqtu2d05kDrDFng==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-use-layout-effect": "1.1.4"
+                "@radix-ui/react-use-layout-effect": "1.1.5"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1742,9 +1751,9 @@
             }
         },
         "node_modules/@radix-ui/react-use-is-hydrated": {
-            "version": "0.1.3",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-is-hydrated/-/react-use-is-hydrated-0.1.3.tgz",
-            "integrity": "sha512-umO/aJ+82CpOnhDZUTbILCQf7kU/g0iv+oGs/Q8jw7IkhWBzaEP4sA268PhFAJTFetbwp3ICc6ktpI4TqtxcIw==",
+            "version": "0.1.4",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-is-hydrated/-/react-use-is-hydrated-0.1.4.tgz",
+            "integrity": "sha512-/YBw+N3MGOcnlLQaAaSdGd0WDGpWStwm8IXgY6TUBcm/oKR5zOzSrr5KPGQFfUZsRmylkdrOvLBpbw44wFbt8g==",
             "license": "MIT",
             "peerDependencies": {
                 "@types/react": "*",
@@ -1757,9 +1766,9 @@
             }
         },
         "node_modules/@radix-ui/react-use-layout-effect": {
-            "version": "1.1.4",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-layout-effect/-/react-use-layout-effect-1.1.4.tgz",
-            "integrity": "sha512-K20DkRkUwDnxEYMBPcg3Y6voLkEy5p5QQmszZgLngKKiC7dzBR/aEuK3w1qlx2JWDUNH6FluahYdgR3BP+QbYw==",
+            "version": "1.1.5",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-layout-effect/-/react-use-layout-effect-1.1.5.tgz",
+            "integrity": "sha512-pcceu8i4sVNC6Ajc2b6WEAIFmKtD00oDiwqIuUyA0q3veVUMDUJs1UzPUkBklaK1ecR8Nbnb6QJNEPZFDjMJFA==",
             "license": "MIT",
             "peerDependencies": {
                 "@types/react": "*",
@@ -1772,9 +1781,9 @@
             }
         },
         "node_modules/@radix-ui/react-use-previous": {
-            "version": "1.1.4",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-previous/-/react-use-previous-1.1.4.tgz",
-            "integrity": "sha512-XoSLhbRbqxFtgJoi2fNHA3C6pDlY34x508vUpUGoFZfvePfHXHbE1lC4FYFMnJWgiCRroSTw6fOsXQoVS9RwZg==",
+            "version": "1.1.5",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-previous/-/react-use-previous-1.1.5.tgz",
+            "integrity": "sha512-EMgI/G0zIvGz00xMQXO5R65KWUs9Dj4spCw57ynAfnNpEUGvelPB3Hk+/jtD9BnLCKJNLDNvUPT37FdUu+7SzA==",
             "license": "MIT",
             "peerDependencies": {
                 "@types/react": "*",
@@ -1787,12 +1796,12 @@
             }
         },
         "node_modules/@radix-ui/react-use-rect": {
-            "version": "1.1.4",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-rect/-/react-use-rect-1.1.4.tgz",
-            "integrity": "sha512-cSOCh6JlkmfjLyNcLiu2nB4v+nm+dkZ+Q5KHWk/soo4U7ZLiEQFKHK9/YmtBHjfCEaU43IBKQOc4/uJmCaiCTQ==",
+            "version": "1.1.5",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-rect/-/react-use-rect-1.1.5.tgz",
+            "integrity": "sha512-PU6qLQO7ervHERWHORhjxXrtSdX2g7Qt1Vb1SPc+u3d/XpVtKxcirpgav3Hhl5mZrPvE+VyN2QT8JrFfGNx0yA==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/rect": "1.1.3"
+                "@radix-ui/rect": "1.1.4"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1805,12 +1814,12 @@
             }
         },
         "node_modules/@radix-ui/react-use-size": {
-            "version": "1.1.5",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-size/-/react-use-size-1.1.5.tgz",
-            "integrity": "sha512-V1McDQkMGzgivwqdu7u96APs7oi0Jvj9LTzgq3WWrDZqxWdAqU9yZnZQqk5OizGFR8badUQwZsrlao7MOlWYOA==",
+            "version": "1.1.6",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-use-size/-/react-use-size-1.1.6.tgz",
+            "integrity": "sha512-wNSAEiqF3HzUQdzWKdU3dKLjEaaOfWZF1eKzmHlSum4P2+E4ZyZW1hOItfEZ9igUiTSP7UsrZ8AniouP/52iPg==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-use-layout-effect": "1.1.4"
+                "@radix-ui/react-use-layout-effect": "1.1.5"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1823,12 +1832,12 @@
             }
         },
         "node_modules/@radix-ui/react-visually-hidden": {
-            "version": "1.2.13",
-            "resolved": "https://registry.npmjs.org/@radix-ui/react-visually-hidden/-/react-visually-hidden-1.2.13.tgz",
-            "integrity": "sha512-feijiN1oPk4rck4u9Dm9tsU4mT6Wp9oeEEhaz1WUEs1VuqLf8xzsFG+Qk+uWq6TnMH9O+WRECRg0NftyP9E4Fw==",
+            "version": "1.2.14",
+            "resolved": "https://registry.npmjs.org/@radix-ui/react-visually-hidden/-/react-visually-hidden-1.2.14.tgz",
+            "integrity": "sha512-jIhHTreT5FjBpZgC7ztsA+ELdBATlCVIPSOp372JzvwFtJb63ozsU8ADJBJo8IVLE70vaFT6O0ywf2spbgWFTg==",
             "license": "MIT",
             "dependencies": {
-                "@radix-ui/react-primitive": "2.2.0"
+                "@radix-ui/react-primitive": "2.2.1"
             },
             "peerDependencies": {
                 "@types/react": "*",
@@ -1846,9 +1855,9 @@
             }
         },
         "node_modules/@radix-ui/rect": {
-            "version": "1.1.3",
-            "resolved": "https://registry.npmjs.org/@radix-ui/rect/-/rect-1.1.3.tgz",
-            "integrity": "sha512-JtyZR+mqgBibTo8xea3B6ZRmzZiM/YeVBtUkas6zMuXjAlfIFIW2FgqeM9eLyvEaYX66vr6DJMK+4U6LV0KhNw==",
+            "version": "1.1.4",
+            "resolved": "https://registry.npmjs.org/@radix-ui/rect/-/rect-1.1.4.tgz",
+            "integrity": "sha512-1VHE+ydUhKgZZWzIi1cymaFyHNXDq4RKm3/0RFtXlUEp0m0V3M7bZohM4hQNk9EsybFJZRB0yj0q6zaD6x7u/A==",
             "license": "MIT"
         },
         "node_modules/@rolldown/binding-android-arm-eabi": {
@@ -3071,13 +3080,13 @@
             }
         },
         "node_modules/@vitejs/plugin-react": {
-            "version": "6.3.0",
-            "resolved": "https://registry.npmjs.org/@vitejs/plugin-react/-/plugin-react-6.3.0.tgz",
-            "integrity": "sha512-H9E955aVvD2F4zNHCw4eIZbIfF6xKldlh7MNu+hSU7xwQzh65lI/N+CJWqmfhi0PEjDXIt/H7T7J/4wU63KJiw==",
+            "version": "6.3.1",
+            "resolved": "https://registry.npmjs.org/@vitejs/plugin-react/-/plugin-react-6.3.1.tgz",
+            "integrity": "sha512-kYc/mQZ8hnpFXNJXdrbm6kUbLya+V+Q5o3V2j06tR+4lVSyY9Pgx0eBw+eYTVseNUiMY2hr/3PM/EHVOYNKuHw==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@rolldown/pluginutils": "^1.0.1"
+                "@rolldown/pluginutils": "^1.1.1"
             },
             "engines": {
                 "node": "^20.19.0 || >=22.12.0"
@@ -3215,18 +3224,6 @@
             "dev": true,
             "license": "Python-2.0"
         },
-        "node_modules/aria-hidden": {
-            "version": "1.2.6",
-            "resolved": "https://registry.npmjs.org/aria-hidden/-/aria-hidden-1.2.6.tgz",
-            "integrity": "sha512-ik3ZgC9dY/lYVVM++OISsaYDeg1tb0VtP5uL3ouh1koGOaUMDPpbFIei4JkFimWUFPn90sbMNMXQAIVOlnYKJA==",
-            "license": "MIT",
-            "dependencies": {
-                "tslib": "^2.0.0"
-            },
-            "engines": {
-                "node": ">=10"
-            }
-        },
         "node_modules/aria-query": {
             "version": "5.3.0",
             "resolved": "https://registry.npmjs.org/aria-query/-/aria-query-5.3.0.tgz",
@@ -3294,9 +3291,9 @@
             }
         },
         "node_modules/baseline-browser-mapping": {
-            "version": "2.11.40",
-            "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.40.tgz",
-            "integrity": "sha512-WJhaQ3kW5+5BpOduI64ewvykhCyK/IHHG5jCIzivmW2nkYPRowUjs0DbBXY4CAr1LLrN7QEzZGL9727aXH9sJA==",
+            "version": "2.11.42",
+            "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.42.tgz",
+            "integrity": "sha512-zZavzWoNo65+3gcv5AQetEgQ86Rbsge3QPe3wjQFjl1D4/mYzqreOR6DkE0SMMBqYr95w0mLi+69+V0SSeOStQ==",
             "dev": true,
             "license": "Apache-2.0",
             "bin": {
@@ -3334,9 +3331,9 @@
             }
         },
         "node_modules/brace-expansion": {
-            "version": "5.1.0",
-            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.0.tgz",
-            "integrity": "sha512-aa11Dv491GKnYqxaul3aRJ0szew7yMJMfZPnqD44NjGrZXoj62l41OEDDpdpC4eE2P88vBFfLuSyRhpG91NUvg==",
+            "version": "5.1.2",
+            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.2.tgz",
+            "integrity": "sha512-ELhY3JEerIBbhgW+rh0/8glkZAaMqn1x3BAvp3yTULSEGozMK/5PT6WTdBgsdvJqwwmv7MAQNOydfYbvK1Vgfw==",
             "license": "MIT",
             "dependencies": {
                 "balanced-match": "^4.0.2"
@@ -3416,9 +3413,9 @@
             "license": "MIT"
         },
         "node_modules/caniuse-lite": {
-            "version": "1.0.30001829",
-            "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001829.tgz",
-            "integrity": "sha512-FeVvlaVr3r+cdHIYXyZhtVkqroSYjYaoNxItxQNjusurUE+IqODawDsbzk02HJgi2RdKiaGGFm+EKbXku+yITg==",
+            "version": "1.0.30001830",
+            "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001830.tgz",
+            "integrity": "sha512-0TFl6VuW52V0JxUPXnqjNNxZ9I8bAH9to34KYZZBUWe/5yD+YBWda/mBXxlwnLLHm5LSoGyyo2KeuNheSJXywA==",
             "dev": true,
             "funding": [
                 {
@@ -3685,9 +3682,9 @@
             "license": "MIT"
         },
         "node_modules/dompurify": {
-            "version": "3.5.0",
-            "resolved": "https://registry.npmjs.org/dompurify/-/dompurify-3.5.0.tgz",
-            "integrity": "sha512-LYC0ZkE8P1V42JsRYTwMdme/2ET8SpOc5AA2eOFjP/IadvRd2fwiT4TVz5vkfy0XUx12aS2UaRkTnfVPNOv9vw==",
+            "version": "3.5.1",
+            "resolved": "https://registry.npmjs.org/dompurify/-/dompurify-3.5.1.tgz",
+            "integrity": "sha512-9fRTM0QJhaSDzR2y4Ym59AW3J3wvNIsQrFQmDilCsExEA/Daks2t5UXh75tE38PB7v8S2/3+JP1UT89Zo9YvEg==",
             "dev": true,
             "license": "(MPL-2.0 OR Apache-2.0)",
             "optionalDependencies": {
@@ -3708,9 +3705,9 @@
             }
         },
         "node_modules/electron-to-chromium": {
-            "version": "1.5.495",
-            "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.495.tgz",
-            "integrity": "sha512-dZcmtNbDI5oeT9uP9Z+D7h/H5C1mvBewDTLgZgo9WgyPmqOXSt2cmoCK99evPygUOn9lyXZ4w0Eb8APrkBjqBA==",
+            "version": "1.5.501",
+            "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.501.tgz",
+            "integrity": "sha512-UVcdnFm1UW3UZBBL/Nsi7mLqdxGqUbzW0rO0WsdEqwJr4vnFWrs93MBig2neS0TnQ5MUCwg3y91FhM/+oZE4hg==",
             "dev": true,
             "license": "ISC"
         },
@@ -3722,9 +3719,9 @@
             "license": "MIT"
         },
         "node_modules/enhanced-resolve": {
-            "version": "5.27.0",
-            "resolved": "https://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-5.27.0.tgz",
-            "integrity": "sha512-Do6BB2xzlcc/odFg+XEYyneAx4T/WfywO71yw9ePS2tVfRsf7JVR4mUeELadIeHzixkzbG5DpluiEFPi2WGfYQ==",
+            "version": "5.27.2",
+            "resolved": "https://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-5.27.2.tgz",
+            "integrity": "sha512-Cpp3nuaI7ZdgEsvVP6zzk08uxrfGTSUnDwijv6PZfe8qHjcUYv5X9bJF71WTt5HwOeaeVandf9zACK4jcWroNw==",
             "license": "MIT",
             "dependencies": {
                 "graceful-fs": "^4.2.4",
@@ -3994,9 +3991,9 @@
             "license": "MIT"
         },
         "node_modules/i18next": {
-            "version": "27.2.10",
-            "resolved": "https://registry.npmjs.org/i18next/-/i18next-27.2.10.tgz",
-            "integrity": "sha512-v2hQPOZ4yvfhK5CNyXevVjneTX85rDxgTKSV96tftmp89yrF1MEFIDV0i6jYKEnzR3lnWDe62HktDFy6624/UQ==",
+            "version": "27.2.11",
+            "resolved": "https://registry.npmjs.org/i18next/-/i18next-27.2.11.tgz",
+            "integrity": "sha512-eVp93JFGHkDvTGnshSzDC+R3Vj1xx4F1Zj8q18CDbt9jeh/chIpKMTQ9Ho8oQTs0gJfJRkQtySk/eUVD2PsooQ==",
             "funding": [
                 {
                     "type": "individual",
@@ -4465,9 +4462,9 @@
             "license": "MIT"
         },
         "node_modules/lru-cache": {
-            "version": "11.5.3",
-            "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-11.5.3.tgz",
-            "integrity": "sha512-U4N8FgzmWxc8k1VH8Kr6lQg18U7Fjvby6wXHVRX/ZZ7IwWbRMgrRbP0Wrb5q5NVinryp4SQampHKdvtecItxUg==",
+            "version": "11.5.4",
+            "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-11.5.4.tgz",
+            "integrity": "sha512-B8nJCTi8JuSaDBg0tBdnImV6j5O2CXaqKfdj24ZTCFbyivN8KZ2Z+RL3aHjwJAfLutD9cNnObG4SIgW4gMufiw==",
             "dev": true,
             "license": "BlueOak-1.0.0",
             "engines": {
@@ -4475,9 +4472,9 @@
             }
         },
         "node_modules/lucide-react": {
-            "version": "1.83.0",
-            "resolved": "https://registry.npmjs.org/lucide-react/-/lucide-react-1.83.0.tgz",
-            "integrity": "sha512-bYosQeQphbbNtdWT4DvY1/wlen2CcsZEQI/pMykcQ8twiu+T7m7cY7s8hOTJiMEAs3nUxCkeCxTe4ohczS5jhA==",
+            "version": "1.88.0",
+            "resolved": "https://registry.npmjs.org/lucide-react/-/lucide-react-1.88.0.tgz",
+            "integrity": "sha512-kXYtoW6WrOopqyMdqOogyUb1LgTQp2RkXtvq3OyQz2owX895fkxaVwQO/eS63ToBCqrUa/BXyd4XM47dzLVs5Q==",
             "license": "ISC",
             "peerDependencies": {
                 "@types/react": "*",
@@ -4518,9 +4515,9 @@
             }
         },
         "node_modules/minimatch": {
-            "version": "11.0.9",
-            "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.9.tgz",
-            "integrity": "sha512-KCFkfyjqerNlSstjlhIGNXIKZGA/6O4V4RlhZ+Dsr621SPPw0mzlypE9D9ZOoPiVefHID+j7/XuMMlqfD/F60Q==",
+            "version": "11.0.10",
+            "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.10.tgz",
+            "integrity": "sha512-L3/cjhQ5E6lft0VCp/2mO3Ic74RnutKy3rz7iGwp/6w1hKcO262g2rbfacFyw6eBig5OdI0nu5PpuA0/WQs9Tw==",
             "license": "BlueOak-1.0.0",
             "dependencies": {
                 "@isaacs/nonrecursive-glob-match": "^1.1.0",
@@ -4670,9 +4667,9 @@
             }
         },
         "node_modules/node-releases": {
-            "version": "2.0.66",
-            "resolved": "https://registry.npmjs.org/node-releases/-/node-releases-2.0.66.tgz",
-            "integrity": "sha512-uSMWN9/XtWzxaE0d9ZNHe00Hda6028AXH3WRjTsK71neiPCSeL5nGSD9MXTQX/6Qx0k7Op1AyyinmIUw9fBzrg==",
+            "version": "2.0.67",
+            "resolved": "https://registry.npmjs.org/node-releases/-/node-releases-2.0.67.tgz",
+            "integrity": "sha512-qgSZT38oj+YV4qyFmdPQEGRFQRP1l8a0wccOECrcrdGl9KldZlCXrEz7uOviThiOWR1KyqiQYeLrf7M9xRi1bg==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -4813,9 +4810,9 @@
             "license": "MIT"
         },
         "node_modules/oxlint": {
-            "version": "1.95.0",
-            "resolved": "https://registry.npmjs.org/oxlint/-/oxlint-1.95.0.tgz",
-            "integrity": "sha512-eNzjFjm1TU02/+ohAJjOB7aekRQgTXhOWxMGscEm8VJMokNnnix+PCZn7kqIuGIqxAoBnHxatqlN3Chz3N6PKA==",
+            "version": "1.96.0",
+            "resolved": "https://registry.npmjs.org/oxlint/-/oxlint-1.96.0.tgz",
+            "integrity": "sha512-jyiSvUjzM6GPHNbNQSk9ov63KDusn7FJaIX4LqxJYN/VnRrEgwMplyZaoAfmVclfzxCmVhaIXLixnRJ2IAa0Hw==",
             "dev": true,
             "license": "MIT",
             "bin": {
@@ -4828,25 +4825,25 @@
                 "url": "https://github.com/sponsors/oxc-project"
             },
             "optionalDependencies": {
-                "@oxlint/binding-android-arm-eabi": "1.95.0",
-                "@oxlint/binding-android-arm64": "1.95.0",
-                "@oxlint/binding-darwin-arm64": "1.95.0",
-                "@oxlint/binding-darwin-x64": "1.95.0",
-                "@oxlint/binding-freebsd-x64": "1.95.0",
-                "@oxlint/binding-linux-arm-gnueabihf": "1.95.0",
-                "@oxlint/binding-linux-arm-musleabihf": "1.95.0",
-                "@oxlint/binding-linux-arm64-gnu": "1.95.0",
-                "@oxlint/binding-linux-arm64-musl": "1.95.0",
-                "@oxlint/binding-linux-ppc64-gnu": "1.95.0",
-                "@oxlint/binding-linux-riscv64-gnu": "1.95.0",
-                "@oxlint/binding-linux-riscv64-musl": "1.95.0",
-                "@oxlint/binding-linux-s390x-gnu": "1.95.0",
-                "@oxlint/binding-linux-x64-gnu": "1.95.0",
-                "@oxlint/binding-linux-x64-musl": "1.95.0",
-                "@oxlint/binding-openharmony-arm64": "1.95.0",
-                "@oxlint/binding-win32-arm64-msvc": "1.95.0",
-                "@oxlint/binding-win32-ia32-msvc": "1.95.0",
-                "@oxlint/binding-win32-x64-msvc": "1.95.0"
+                "@oxlint/binding-android-arm-eabi": "1.96.0",
+                "@oxlint/binding-android-arm64": "1.96.0",
+                "@oxlint/binding-darwin-arm64": "1.96.0",
+                "@oxlint/binding-darwin-x64": "1.96.0",
+                "@oxlint/binding-freebsd-x64": "1.96.0",
+                "@oxlint/binding-linux-arm-gnueabihf": "1.96.0",
+                "@oxlint/binding-linux-arm-musleabihf": "1.96.0",
+                "@oxlint/binding-linux-arm64-gnu": "1.96.0",
+                "@oxlint/binding-linux-arm64-musl": "1.96.0",
+                "@oxlint/binding-linux-ppc64-gnu": "1.96.0",
+                "@oxlint/binding-linux-riscv64-gnu": "1.96.0",
+                "@oxlint/binding-linux-riscv64-musl": "1.96.0",
+                "@oxlint/binding-linux-s390x-gnu": "1.96.0",
+                "@oxlint/binding-linux-x64-gnu": "1.96.0",
+                "@oxlint/binding-linux-x64-musl": "1.96.0",
+                "@oxlint/binding-openharmony-arm64": "1.96.0",
+                "@oxlint/binding-win32-arm64-msvc": "1.96.0",
+                "@oxlint/binding-win32-ia32-msvc": "1.96.0",
+                "@oxlint/binding-win32-x64-msvc": "1.96.0"
             },
             "peerDependencies": {
                 "oxlint-tsgolint": ">=7.0.2008",
@@ -4955,13 +4952,13 @@
             "license": "MIT"
         },
         "node_modules/playwright": {
-            "version": "1.65.1",
-            "resolved": "https://registry.npmjs.org/playwright/-/playwright-1.65.1.tgz",
-            "integrity": "sha512-vJ1FuoOrNwOKHUIVEvSt3jT1L+wjjDpwhwIstKtfvTh8XIG4FG4bIFuvNdMxi81LGfAhUgUZleVFaOLY4RIUUw==",
+            "version": "1.65.2",
+            "resolved": "https://registry.npmjs.org/playwright/-/playwright-1.65.2.tgz",
+            "integrity": "sha512-Bfg9lfUnqknFzjWrvz2GMckl656TWYwDHiR+T8MQK1V+Sp1D+ODuxpcsnMQ31BYH+LBiKs6kXRMInesqO8F41w==",
             "dev": true,
             "license": "Apache-2.0",
             "dependencies": {
-                "playwright-core": "1.65.1"
+                "playwright-core": "1.65.2"
             },
             "bin": {
                 "playwright": "cli.js"
@@ -4971,9 +4968,9 @@
             }
         },
         "node_modules/playwright-core": {
-            "version": "1.65.1",
-            "resolved": "https://registry.npmjs.org/playwright-core/-/playwright-core-1.65.1.tgz",
-            "integrity": "sha512-hqPpz7blSMPxWVdoeE1yiBSzXsKiVOd2k+kjCvmUywD2GPO2Dd9HfcWnq9NN0GHbNZDFgZ9JfBFr+X5/BLo0qw==",
+            "version": "1.65.2",
+            "resolved": "https://registry.npmjs.org/playwright-core/-/playwright-core-1.65.2.tgz",
+            "integrity": "sha512-aHu9F46Mx5ha9iiB+VLZMUUtex3PBw4am9MHptc0IXaJhz++6YXsH96eEyThwCwMkIUiB8TdZcwXqnb3xKDzmA==",
             "dev": true,
             "license": "Apache-2.0",
             "bin": {
@@ -4984,9 +4981,9 @@
             }
         },
         "node_modules/postcss": {
-            "version": "8.5.33",
-            "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.33.tgz",
-            "integrity": "sha512-RVHEU9/Pp1Fnjr/MpAJsZoADukCKhfIi15OunEYiGktIkYLkPVvC1sioWolGDS7XByMTx9m/IGbro0Js13zhnQ==",
+            "version": "8.5.34",
+            "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.34.tgz",
+            "integrity": "sha512-P1Qzj0XXZjMda74C7qiVnBG90UKNbyNUAOeQRBW8X63RsIMV57gevRqjnkELdwtZ/S2/uQFksJhmwuN8xShLPw==",
             "funding": [
                 {
                     "type": "opencollective",
@@ -5005,7 +5002,7 @@
             "dependencies": {
                 "nanoid": "^3.3.20",
                 "picocolors": "^1.1.1",
-                "source-map-js": "^1.2.2"
+                "source-map-js": "^1.2.4"
             },
             "engines": {
                 "node": "^10 || ^12 || >=14"
@@ -5180,9 +5177,9 @@
             }
         },
         "node_modules/react-hook-form": {
-            "version": "7.92.0",
-            "resolved": "https://registry.npmjs.org/react-hook-form/-/react-hook-form-7.92.0.tgz",
-            "integrity": "sha512-O5ILyY5fYHN7N13Pfxpe55KboyNFsJdM03BHpshQkClJd8raugiAUGY7VjifITrfhVxyx81ko25azXCoayhf1w==",
+            "version": "7.93.0",
+            "resolved": "https://registry.npmjs.org/react-hook-form/-/react-hook-form-7.93.0.tgz",
+            "integrity": "sha512-2SOCGeOwo6l9e9ztFj43WaqfxHYmum0hPtESqbfLxMJVdcDtHk6SU0Jp5ErBDNYilCO6hRJeMu79cqZuMQAhsA==",
             "license": "MIT",
             "engines": {
                 "node": ">=18.0.0"
@@ -5520,9 +5517,9 @@
             "license": "MIT"
         },
         "node_modules/simple-icons": {
-            "version": "16.38.1",
-            "resolved": "https://registry.npmjs.org/simple-icons/-/simple-icons-16.38.1.tgz",
-            "integrity": "sha512-q4JnGp1cgeASp4jzEsmSh/7BD/e2y7aYO8XST+QBEvOJ5wzZ/9WRmKsI+QUwkfPUSiXC+sfh2+QetD38zl3N0g==",
+            "version": "16.39.0",
+            "resolved": "https://registry.npmjs.org/simple-icons/-/simple-icons-16.39.0.tgz",
+            "integrity": "sha512-LHSABBcOUtTnBTclT0cNigYQkcYrJQONMD3E3FTIfkg3i2BOH7y8U8dYJapwxODMLgK5QRNlmKGzLZF1gLE6mQ==",
             "funding": [
                 {
                     "type": "opencollective",
@@ -5555,9 +5552,9 @@
             }
         },
         "node_modules/source-map-js": {
-            "version": "1.2.4",
-            "resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.2.4.tgz",
-            "integrity": "sha512-J7ZjMvHd9O1fcT/5V09QWaaSl2BbWx3F6O08spde82Namf9UB0GxRVIPiNbVsdKkoizHiSpTodo3vp2bAy91MA==",
+            "version": "1.3.0",
+            "resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.3.0.tgz",
+            "integrity": "sha512-pdUVfIWcK0kCgK831ibqkZDcL7I9zljjOu0TQFnA+fiQ6y1CYqYB7RkTOHHO45FGMg5P/Mvk/+4ToQ7gAYAL5Q==",
             "license": "BSD-3-Clause",
             "engines": {
                 "node": ">=6.0.0"
@@ -5735,9 +5732,9 @@
             }
         },
         "node_modules/tailwind-merge": {
-            "version": "3.7.1",
-            "resolved": "https://registry.npmjs.org/tailwind-merge/-/tailwind-merge-3.7.1.tgz",
-            "integrity": "sha512-v7y4BV4FUlO8exj/4M5UXKeoowDiuugVUg3tkMNIyOUCOHy5xp8+5aWQeXCtZ2491sUV1YPsVeM9EveZ6/xuZQ==",
+            "version": "3.7.3",
+            "resolved": "https://registry.npmjs.org/tailwind-merge/-/tailwind-merge-3.7.3.tgz",
+            "integrity": "sha512-mso1nJGehpi+6B8vjy21KqSBRiH07O2gTohSaf7TjbNTYRtT8CHqKJ+6IykDEhfE8e1UpKX7Cx5WjL3QI7jbrQ==",
             "license": "MIT",
             "funding": {
                 "type": "github",
@@ -5760,9 +5757,9 @@
             }
         },
         "node_modules/tapable": {
-            "version": "2.3.4",
-            "resolved": "https://registry.npmjs.org/tapable/-/tapable-2.3.4.tgz",
-            "integrity": "sha512-NHFiWnAbMJxNNpBwiO7jJVGDuqMxT9/oV8v57RR+fgBQShkJil5inGD8/xWy0hjLyHQyX1tu27QANhlz3KBqCg==",
+            "version": "2.3.6",
+            "resolved": "https://registry.npmjs.org/tapable/-/tapable-2.3.6.tgz",
+            "integrity": "sha512-PLvwBVHOkT+I3o03s88ZTNf9xid1+7kS5qGKxIXUsC8iEfpmvRYCzptLiajDcpbS8tVmMUlAFQk9NdgF1UUQWA==",
             "license": "MIT",
             "engines": {
                 "node": ">=6"
@@ -5783,9 +5780,9 @@
             }
         },
         "node_modules/tinyexec": {
-            "version": "1.4.0",
-            "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.4.0.tgz",
-            "integrity": "sha512-PV6lIcJQh57aFeJDwx16JNHmgFRh5xguzallrDW1qe8nAghYgr5MKz2K5k7wEyV/ygZhdnIAP8+HZSarHPBCsg==",
+            "version": "1.5.0",
+            "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.5.0.tgz",
+            "integrity": "sha512-3ceVRkbEofk74zXCqiwhSlbxt62E8qveDnmC7Fn1d9FZ1cIgk1/fcZWzq+vBpWg+GRpQ8jbzDCFS/ZasEbkp6w==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -5810,22 +5807,22 @@
             }
         },
         "node_modules/tldts": {
-            "version": "7.6.2",
-            "resolved": "https://registry.npmjs.org/tldts/-/tldts-7.6.2.tgz",
-            "integrity": "sha512-IylRLICacWmPVf5tQIOvKkZzf2Vp8qJT3bAZox+3bWXj5P/pn45PC1a9l86loP7D/ywbSt/h/NnyIoR0fg4utA==",
+            "version": "7.6.5",
+            "resolved": "https://registry.npmjs.org/tldts/-/tldts-7.6.5.tgz",
+            "integrity": "sha512-S0E8vCrjPG/ZkkCcE+7j8lgTmTUlhMqEGJ00mnYA4xZs5UY1sVfj2Vhh9X3vL4r2aW09/Okx7T43iBb0CbJykA==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "tldts-core": "^7.6.2"
+                "tldts-core": "^7.6.5"
             },
             "bin": {
                 "tldts": "bin/cli.js"
             }
         },
         "node_modules/tldts-core": {
-            "version": "7.6.2",
-            "resolved": "https://registry.npmjs.org/tldts-core/-/tldts-core-7.6.2.tgz",
-            "integrity": "sha512-/ZG+gignPzfgtpWNnbS7AKcU1ptt9jDqhIlr7vHOaw/Psz6HjXyB2CeFS3RrUGYwER/Q4F6IS8+9rZuYfRUz+Q==",
+            "version": "7.6.5",
+            "resolved": "https://registry.npmjs.org/tldts-core/-/tldts-core-7.6.5.tgz",
+            "integrity": "sha512-dcPNRMXwCKhW3IEuq3Z+plhj5O47f0YnAT66YG1TlYcha3pMySDOKI8ywUJI2QNpOWLRAzAVrNuZD3qzDeK+IQ==",
             "dev": true,
             "license": "MIT"
         },
@@ -5913,9 +5910,9 @@
             }
         },
         "node_modules/undici": {
-            "version": "8.14.0",
-            "resolved": "https://registry.npmjs.org/undici/-/undici-8.14.0.tgz",
-            "integrity": "sha512-MqM6wqORYo0jb1WFUwFKZTFWFz6VeBMPj9op5Hq+RvlrQjISQCyLEfx5+/iqOLWC/LL1HliJ5t0NP1BgYpXeVQ==",
+            "version": "8.14.1",
+            "resolved": "https://registry.npmjs.org/undici/-/undici-8.14.1.tgz",
+            "integrity": "sha512-mZ8eZekRw1Cv94xAigmXNwZJqvLz8VSt4w61TYkf61twqjTMog818vNzOIbnnuUeyWE5VrKQHG3607WVwRHEGQ==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -6026,16 +6023,16 @@
             }
         },
         "node_modules/vite": {
-            "version": "8.4.0",
-            "resolved": "https://registry.npmjs.org/vite/-/vite-8.4.0.tgz",
-            "integrity": "sha512-X2nUJg+9cutlz3hzqyO6p+WTwk9H257DjwAEf9EQYUFrQbDItmetadi9gYmb+l7VDy4r3VXLUnmLTwuPmzejDw==",
+            "version": "8.4.1",
+            "resolved": "https://registry.npmjs.org/vite/-/vite-8.4.1.tgz",
+            "integrity": "sha512-2bl8n3+GkKBKQQR8CZC+t+3NvjWCBNh9S0Dbfu7hr7+Jjeg71jcZk7uKF6mo8GZXjIws+Nl6jhvAfHUO320VuQ==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
                 "lightningcss": "^1.33.0",
                 "picomatch": "^4.0.7",
-                "postcss": "^8.5.33",
-                "rolldown": "~1.3.2",
+                "postcss": "^8.5.34",
+                "rolldown": "~1.3.4",
                 "tinyglobby": "^0.2.17"
             },
             "bin": {
diff --git a/pkgs/by-name/ne/nezha-theme-admin/package.nix b/pkgs/by-name/ne/nezha-theme-admin/package.nix
index b6d646b63144..b256708691b2 100644
--- a/pkgs/by-name/ne/nezha-theme-admin/package.nix
+++ b/pkgs/by-name/ne/nezha-theme-admin/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "nezha-theme-admin";
-  version = "2.7.1";
+  version = "2.9.1";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "admin-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Qd/nRlsDaBK2JgDPjtma+P6Juf4Yr0I1R2Rht0WVi/0=";
+    hash = "sha256-6McHZVGKkBGH0xjS2tUYq2Cd/gHqnmcc+85Uyo2IpO0=";
   };
 
   # TODO: Remove after upstream fixes resolved missing.
@@ -20,7 +20,7 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-sl9RYa07pIj/Fyj6GjYnOkCLrwSouf7NGjdxCC5sKV8=";
+  npmDepsHash = "sha256-mMrm09xZ+UnHvHroHRJrHWzwjkE5NhklLJub04sX8tI=";
   npmFlags = [ "--legacy-peer-deps" ];
   npmPackFlags = [ "--ignore-scripts" ];
   npmBuildScript = "build-ignore-error";
