From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nezha-theme-admin: 2.6.1 -> 2.7.1
Date: Sat, 05 Dec 2026 03:31:09 +0000
Message-ID: <597782.patch.6a3a8887a317@nixpkgs.nixlore.dev>
In-Reply-To: <597782@nixpkgs.nixlore.dev>
References: <597782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597782/commits/6a3a8887a3175771d30ab64423d5d84b363e0a78
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nezhahq/admin-frontend/releases/tag/v2.7.1
(cherry picked from commit 071a163497097cdef6d61f2319f174805dbf494b)
---
 .../ne/nezha-theme-admin/package-lock.json    | 1841 +++++++----------
 pkgs/by-name/ne/nezha-theme-admin/package.nix |    6 +-
 2 files changed, 737 insertions(+), 1110 deletions(-)

diff --git a/pkgs/by-name/ne/nezha-theme-admin/package-lock.json b/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
index a9e243d9beaf..2abadfcc7d14 100644
--- a/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
+++ b/pkgs/by-name/ne/nezha-theme-admin/package-lock.json
@@ -8,7 +8,7 @@
             "name": "admin-frontend",
             "version": "0.0.0",
             "dependencies": {
-                "@hookform/resolvers": "^6.0.0",
+                "@hookform/resolvers": "^7.0.9",
                 "@radix-ui/react-alert-dialog": "^1.2.1",
                 "@radix-ui/react-avatar": "^1.3.1",
                 "@radix-ui/react-checkbox": "^1.4.1",
@@ -23,9 +23,9 @@
                 "@radix-ui/react-slot": "^1.5.0",
                 "@radix-ui/react-switch": "^1.4.1",
                 "@radix-ui/react-tabs": "^1.2.1",
-                "@tailwindcss/postcss": "^4.3.3",
+                "@tailwindcss/postcss": "^4.3.5",
                 "@tanstack/react-table": "^9.3.1",
-                "@trivago/prettier-plugin-sort-imports": "^6.0.2",
+                "@trivago/prettier-plugin-sort-imports": "^6.0.3",
                 "@types/luxon": "^3.7.6",
                 "@xterm/addon-fit": "^0.11.0",
                 "@xterm/xterm": "^6.0.0",
@@ -34,47 +34,47 @@
                 "cmdk": "^1.1.1",
                 "copy-to-clipboard": "^4.0.2",
                 "date-fns": "^4.4.0",
-                "framer-motion": "^14.4.0",
-                "i18next": "^26.5.3",
-                "i18next-browser-languagedetector": "^8.2.1",
+                "framer-motion": "^14.14.0",
+                "i18next": "^27.2.7",
+                "i18next-browser-languagedetector": "^8.3.1",
                 "jotai-zustand": "^0.6.0",
-                "lucide-react": "^1.60.0",
+                "lucide-react": "^1.79.0",
                 "luxon": "^3.7.2",
                 "next-themes": "^0.4.6",
                 "prettier-plugin-tailwindcss": "^0.8.1",
                 "react": "^19.3.1",
                 "react-day-picker": "^10.0.2",
                 "react-dom": "^19.3.1",
-                "react-hook-form": "^7.90.0",
-                "react-i18next": "^17.1.0",
-                "react-router-dom": "^7.18.4",
-                "react-virtuoso": "^4.18.19",
-                "simple-icons": "^16.35.0",
+                "react-hook-form": "^7.92.0",
+                "react-i18next": "^18.0.3",
+                "react-router-dom": "^7.18.7",
+                "react-virtuoso": "^4.18.24",
+                "simple-icons": "^16.38.1",
                 "sonner": "^2.0.8",
                 "swr": "^2.5.1",
-                "tailwind-merge": "^3.7.0",
+                "tailwind-merge": "^3.7.1",
                 "tailwindcss-animate": "^1.0.7",
                 "vaul": "^1.1.2",
                 "zod": "^4.6.7",
-                "zustand": "^5.0.15"
+                "zustand": "^5.1.0"
             },
             "devDependencies": {
-                "@playwright/test": "^1.64.1",
+                "@playwright/test": "^1.65.1",
                 "@testing-library/dom": "^10.4.2",
                 "@testing-library/react": "^16.3.3",
-                "@types/node": "^26.6.5",
-                "@types/react": "^19.3.0",
+                "@types/node": "^26.6.7",
+                "@types/react": "^19.3.1",
                 "@types/react-dom": "^19.3.0",
-                "@vitejs/plugin-react": "^6.1.2",
-                "autoprefixer": "^10.6.1",
-                "jsdom": "^30.1.3",
-                "oxlint": "1.89.0",
-                "postcss": "8.5.31",
-                "swagger-typescript-api": "^13.13.0",
-                "tailwindcss": "4.3.3",
+                "@vitejs/plugin-react": "^6.3.0",
+                "autoprefixer": "^10.7.0",
+                "jsdom": "^31.0.1",
+                "oxlint": "1.95.0",
+                "postcss": "8.5.33",
+                "swagger-typescript-api": "^13.15.0",
+                "tailwindcss": "4.3.5",
                 "typescript": "~7.0.2",
-                "vite": "^8.3.4",
-                "vitest": "^5.0.5"
+                "vite": "^8.3.8",
+                "vitest": "^5.1.1"
             }
         },
         "node_modules/@alloc/quick-lru": {
@@ -141,39 +141,6 @@
                 "openapi-types": ">=7"
             }
         },
-        "node_modules/@asamuzakjp/css-color": {
-            "version": "7.1.9",
-            "resolved": "https://registry.npmjs.org/@asamuzakjp/css-color/-/css-color-7.1.9.tgz",
-            "integrity": "sha512-vZ6JQVq8Ivgz6b/IBlAf90wZviXdluY13cQOPO+nJHbmXwGrPl2GcpqUY7a55/8ZVdfONXpCFMpRijOBCHNlcQ==",
-            "dev": true,
-            "license": "MIT",
-            "dependencies": {
-                "@csstools/css-calc": "^3.4.3",
-                "@csstools/css-color-parser": "^4.2.6",
-                "@csstools/css-parser-algorithms": "^4.0.2",
-                "@csstools/css-tokenizer": "^4.0.2",
-                "lru-cache": "^11.5.3"
-            },
-            "engines": {
-                "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
-            }
-        },
-        "node_modules/@asamuzakjp/dom-selector": {
-            "version": "10.0.5",
-            "resolved": "https://registry.npmjs.org/@asamuzakjp/dom-selector/-/dom-selector-10.0.5.tgz",
-            "integrity": "sha512-EgmJ7oEaGQECTn3H3wmnQpEy4hKY66VvM7VQndwPIQob3p877BgbyOUE3EX0LgXQCciF2H8KMdR+RznqjMNOLw==",
-            "dev": true,
-            "license": "MIT",
-            "dependencies": {
-                "bidi-js": "^1.1.0",
-                "css-tree": "^3.2.1",
-                "is-potential-custom-element-name": "^1.0.1",
-                "lru-cache": "^11.5.3"
-            },
-            "engines": {
-                "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
-            }
-        },
         "node_modules/@babel/code-frame": {
             "version": "7.29.7",
             "resolved": "https://registry.npmjs.org/@babel/code-frame/-/code-frame-7.29.7.tgz",
@@ -189,13 +156,13 @@
             }
         },
         "node_modules/@babel/generator": {
-            "version": "7.29.8",
-            "resolved": "https://registry.npmjs.org/@babel/generator/-/generator-7.29.8.tgz",
-            "integrity": "sha512-gZbepsdh3WDtgZKWL+vTPh71LSBrm/Y4/QDZBVCcYfmeTEEuoOYwlSy+G1StfJg+/Zy550u/3TATbm7qDbbMtg==",
+            "version": "7.29.16",
+            "resolved": "https://registry.npmjs.org/@babel/generator/-/generator-7.29.16.tgz",
+            "integrity": "sha512-yRtddtrcYdLJt0l70aP7usb2YpMHNXAdAvJW2hXdka5boR4vKMS/F5BTR5sULkbht9xPk/EKzbY2mCczMutZqQ==",
             "license": "MIT",
             "dependencies": {
-                "@babel/parser": "^7.29.8",
-                "@babel/types": "^7.29.8",
+                "@babel/parser": "^7.29.15",
+                "@babel/types": "^7.29.15",
                 "@jridgewell/gen-mapping": "^0.3.12",
                 "@jridgewell/trace-mapping": "^0.3.28",
                 "jsesc": "^3.0.2"
@@ -214,9 +181,9 @@
             }
         },
         "node_modules/@babel/helper-string-parser": {
-            "version": "7.29.11",
-            "resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.29.11.tgz",
-            "integrity": "sha512-snZbO7MEDOof+hvNa97EjEY7qD7h2kwvQr5AJC3ZhQudKW5dnej6k3kP9NQV88hJwaS8vDqRLFo9rivLEhle2g==",
+            "version": "7.29.15",
+            "resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.29.15.tgz",
+            "integrity": "sha512-C2FuapQ2Kh1OnVHAoLi5rD3GBJ8COb9Q609T6HEpLqaBAo560PDP5OxBE5dCI/h951MBO/+bCUYU5SZ+8ZlV+w==",
             "license": "MIT",
             "engines": {
                 "node": ">=6.9.0"
@@ -232,12 +199,12 @@
             }
         },
         "node_modules/@babel/parser": {
-            "version": "7.29.11",
-            "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.11.tgz",
-            "integrity": "sha512-OZ6+oaK7GMyg3IfCpj8JOmn8n+w2rJbDT0LLfVDTLb1ZFeKDh3AiNELgCMUw175IJHSkLl74hG0M0VLsvx+gag==",
+            "version": "7.29.15",
+            "resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.29.15.tgz",
+            "integrity": "sha512-RpKWyisHoP81twtSCgmE02iU0RnPcq1DN5bBEbpUePrjA9Q3wXhufnCJrrayPpoZieqFh3zyZQqwtSK0gGccRA==",
             "license": "MIT",
             "dependencies": {
-                "@babel/types": "^7.29.11"
+                "@babel/types": "^7.29.15"
             },
             "bin": {
                 "parser": "bin/babel-parser.js"
@@ -247,9 +214,9 @@
             }
         },
         "node_modules/@babel/runtime": {
-            "version": "7.29.10",
-            "resolved": "https://registry.npmjs.org/@babel/runtime/-/runtime-7.29.10.tgz",
-            "integrity": "sha512-NpugTzbKgGrNe45Ui32cN8vCFFMxVtP/9rtfwv0nP5FRDAjvYBxJcLVpYA9mr1jxP6cnIT7x9LUzuDTbWYYNRA==",
+            "version": "7.29.16",
+            "resolved": "https://registry.npmjs.org/@babel/runtime/-/runtime-7.29.16.tgz",
+            "integrity": "sha512-LKBjGopxrQE0aFucNL69OyyyF143MOWUULEOftU3oCgyD35Sy84UUpVnt/sNvTb7ZmCyALSt7om+fojlW35zYQ==",
             "license": "MIT",
             "engines": {
                 "node": ">=6.9.0"
@@ -270,17 +237,17 @@
             }
         },
         "node_modules/@babel/traverse": {
-            "version": "7.29.10",
-            "resolved": "https://registry.npmjs.org/@babel/traverse/-/traverse-7.29.10.tgz",
-            "integrity": "sha512-B3lYAs2nkKskbgQ1nfy8Ma9ao9Q1rntTAQHrzzyDuj+TSO+X3le6PfWwqDvodsb+OumE10eMFfuMCTQSQ5iuIQ==",
+            "version": "7.29.16",
+            "resolved": "https://registry.npmjs.org/@babel/traverse/-/traverse-7.29.16.tgz",
+            "integrity": "sha512-a16ah9dTLOLUq5BL7NElJ7keefg/276vgfTfExDf1PizddYboqRnQXDTooVPb0VArIqrKe8KLlghnTxlZFEZtQ==",
             "license": "MIT",
             "dependencies": {
                 "@babel/code-frame": "^7.29.7",
-                "@babel/generator": "^7.29.8",
+                "@babel/generator": "^7.29.16",
                 "@babel/helper-globals": "^7.29.7",
-                "@babel/parser": "^7.29.9",
+                "@babel/parser": "^7.29.15",
                 "@babel/template": "^7.29.7",
-                "@babel/types": "^7.29.8",
+                "@babel/types": "^7.29.15",
                 "debug": "^4.3.1"
             },
             "engines": {
@@ -288,12 +255,12 @@
             }
         },
         "node_modules/@babel/types": {
-            "version": "7.29.11",
-            "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.29.11.tgz",
-            "integrity": "sha512-WCsemW40Cpc6gouC1SrY6PBaZ+oLRlEVY9XBvZBI7il/HyUrb2nJ505wE1MHEFyDZNnrWDEuy4jL50WVHfTTSQ==",
+            "version": "7.29.15",
+            "resolved": "https://registry.npmjs.org/@babel/types/-/types-7.29.15.tgz",
+            "integrity": "sha512-/XKpKDakL//LZ66bq1XsZOswuqeI5MZqPLDu18o3XdkU1fNJ7bdPtzgnc4ZNS+bBGHV0FJG8jjb8SwcC3nNVQQ==",
             "license": "MIT",
             "dependencies": {
-                "@babel/helper-string-parser": "^7.29.11",
+                "@babel/helper-string-parser": "^7.29.15",
                 "@babel/helper-validator-identifier": "^7.29.7"
             },
             "engines": {
@@ -330,159 +297,6 @@
             "dev": true,
             "license": "MIT OR Apache-2.0"
         },
-        "node_modules/@bramus/specificity": {
-            "version": "2.4.3",
-            "resolved": "https://registry.npmjs.org/@bramus/specificity/-/specificity-2.4.3.tgz",
-            "integrity": "sha512-0GEz8qJWokkUVYQYRukmkSHIFNoBH8QTreeHrAFbvz1XFYc3Y+puhMs8PQ5x8GNugiC2l5jvDBXKLbBIByeSBw==",
-            "dev": true,
-            "license": "MIT",
-            "dependencies": {
-                "css-tree": "^3.2.1"
-            },
-            "bin": {
-                "specificity": "bin/cli.js"
-            }
-        },
-        "node_modules/@csstools/color-helpers": {
-            "version": "6.1.2",
-            "resolved": "https://registry.npmjs.org/@csstools/color-helpers/-/color-helpers-6.1.2.tgz",
-            "integrity": "sha512-grhRy3OKmniaAEKXMjua5z/EODX0MSqBGjunw8+j/3HQjOnahs2AGhvEOIYVUWcU6ScApbhLhVrQTX8XqrMrow==",
-            "dev": true,
-            "funding": [
-                {
-                    "type": "github",
-                    "url": "https://github.com/sponsors/csstools"
-                },
-                {
-                    "type": "opencollective",
-                    "url": "https://opencollective.com/csstools"
-                }
-            ],
-            "license": "MIT-0",
-            "engines": {
-                "node": ">=20.19.0"
-            }
-        },
-        "node_modules/@csstools/css-calc": {
-            "version": "3.4.3",
-            "resolved": "https://registry.npmjs.org/@csstools/css-calc/-/css-calc-3.4.3.tgz",
-            "integrity": "sha512-iex20d8CHVkyvg6B7UKV7uHnI2Bqo9g+EFfT9E0y+GvTvhZ/DwONJ+9aKb1dlqm0ZiGsL5RXjp0fCoJYnkeDjA==",
-            "dev": true,
-            "funding": [
-                {
-                    "type": "github",
-                    "url": "https://github.com/sponsors/csstools"
-                },
-                {
-                    "type": "opencollective",
-                    "url": "https://opencollective.com/csstools"
-                }
-            ],
-            "license": "MIT",
-            "engines": {
-                "node": ">=20.19.0"
-            },
-            "peerDependencies": {
-                "@csstools/css-parser-algorithms": "^4.0.2",
-                "@csstools/css-tokenizer": "^4.0.2"
-            }
-        },
-        "node_modules/@csstools/css-color-parser": {
-            "version": "4.2.6",
-            "resolved": "https://registry.npmjs.org/@csstools/css-color-parser/-/css-color-parser-4.2.6.tgz",
-            "integrity": "sha512-iiPQ3iRWwnJkeEn6RIu6SJPr7hYrLz6XZ9s/QZl+2/LI5KQVjpl2fdmDSZKuD4xP6GMmMPgHFFXg6k1Wkz0Trg==",
-            "dev": true,
-            "funding": [
-                {
-                    "type": "github",
-                    "url": "https://github.com/sponsors/csstools"
-                },
-                {
-                    "type": "opencollective",
-                    "url": "https://opencollective.com/csstools"
-                }
-            ],
-            "license": "MIT",
-            "dependencies": {
-                "@csstools/color-helpers": "^6.1.2",
-                "@csstools/css-calc": "^3.4.3"
-            },
-            "engines": {
-                "node": ">=20.19.0"
-            },
-            "peerDependencies": {
-                "@csstools/css-parser-algorithms": "^4.0.2",
-                "@csstools/css-tokenizer": "^4.0.2"
-            }
-        },
-        "node_modules/@csstools/css-parser-algorithms": {
-            "version": "4.0.2",
-            "resolved": "https://registry.npmjs.org/@csstools/css-parser-algorithms/-/css-parser-algorithms-4.0.2.tgz",
-            "integrity": "sha512-40cSKyMvK+tq4qz6Awrlye2WGuOKt3FwPgtGg6KTfbHOWNw+Rk1rzbAtZnZ6IBhsY491HLRnDXwoyBAijmmILA==",
-            "dev": true,
-            "funding": [
-                {
-                    "type": "github",
-                    "url": "https://github.com/sponsors/csstools"
-                },
-                {
-                    "type": "opencollective",
-                    "url": "https://opencollective.com/csstools"
-                }
-            ],
-            "license": "MIT",
-            "engines": {
-                "node": ">=20.19.0"
-            },
-            "peerDependencies": {
-                "@csstools/css-tokenizer": "^4.0.2"
-            }
-        },
-        "node_modules/@csstools/css-syntax-patches-for-csstree": {
-            "version": "1.1.15",
-            "resolved": "https://registry.npmjs.org/@csstools/css-syntax-patches-for-csstree/-/css-syntax-patches-for-csstree-1.1.15.tgz",
-            "integrity": "sha512-J0u7HkVl2nzSlhsiTOp4AmwcUQ3D+mGEEKfBy/7To5/y7F2OHwyLrXfrhR0SMgr4p5Lo+eaMVSeai24zUcBIxA==",
-            "dev": true,
-            "funding": [
-                {
-                    "type": "github",
-                    "url": "https://github.com/sponsors/csstools"
-                },
-                {
-                    "type": "opencollective",
-                    "url": "https://opencollective.com/csstools"
-                }
-            ],
-            "license": "MIT-0",
-            "peerDependencies": {
-                "css-tree": "^3.2.1"
-            },
-            "peerDependenciesMeta": {
-                "css-tree": {
-                    "optional": true
-                }
-            }
-        },
-        "node_modules/@csstools/css-tokenizer": {
-            "version": "4.0.2",
-            "resolved": "https://registry.npmjs.org/@csstools/css-tokenizer/-/css-tokenizer-4.0.2.tgz",
-            "integrity": "sha512-OoKoR0f76dCY666JlcbhmVTs2drYj1GUXZTYTcbUgJjh9Nv41aFfZ21bPQTERm5+L5cBDo466NltB2lplS5GBw==",
-            "dev": true,
-            "funding": [
-                {
-                    "type": "github",
-                    "url": "https://github.com/sponsors/csstools"
-                },
-                {
-                    "type": "opencollective",
-                    "url": "https://opencollective.com/csstools"
-                }
-            ],
-            "license": "MIT",
-            "engines": {
-                "node": ">=20.19.0"
-            }
-        },
         "node_modules/@date-fns/tz": {
             "version": "1.5.0",
             "resolved": "https://registry.npmjs.org/@date-fns/tz/-/tz-1.5.0.tgz",
@@ -553,28 +367,26 @@
             "license": "MIT"
         },
         "node_modules/@hookform/resolvers": {
-            "version": "6.0.0",
-            "resolved": "https://registry.npmjs.org/@hookform/resolvers/-/resolvers-6.0.0.tgz",
-            "integrity": "sha512-6iBzQnB+YwAveVc8HUi6QYLITn5X+xNKRMFIcNXHZlvp2aTI7yWbj4n/JodXxirMCcBc4VCjb2aYAJh4x07mVw==",
+            "version": "7.0.9",
+            "resolved": "https://registry.npmjs.org/@hookform/resolvers/-/resolvers-7.0.9.tgz",
+            "integrity": "sha512-Ir3c/wEDz3+bryCwavOP4i930LIAqBugJalnipVZnAR5zC2yGieRMHVLs1D5PxzJBwCmQB4WVAvNlo5HJMa2WQ==",
             "license": "MIT",
             "dependencies": {
                 "@standard-schema/utils": "^0.3.0"
             },
             "peerDependencies": {
-                "@sinclair/typebox": ">=0.25.24",
                 "@standard-schema/spec": "^1.0.0",
-                "@typeschema/main": ">=0.13.7",
                 "@vinejs/vine": "^2.0.0 || ^3.0.0 || ^4.0.0",
                 "ajv": "^8.12.0",
                 "ajv-errors": "^3.0.0",
-                "ajv-formats": "^2.1.1",
-                "arktype": "^2.0.0",
+                "ajv-formats": "^2.1.1 || ^3.0.0",
+                "arktype": "^2.0.0 || ^3.0.0",
                 "ata-validator": "^1.23.0",
                 "class-transformer": ">=0.4.0",
                 "class-validator": ">=0.12.0",
                 "computed-types": "^1.0.0",
                 "effect": "^4.0.0",
-                "fluentvalidation-ts": "^3.0.0",
+                "fluentvalidation-ts": "^3.0.0 || ^4.0.0 || ^5.0.0",
                 "fp-ts": "^2.7.0",
                 "io-ts": "^2.0.0",
                 "joi": "^17.0.0 || ^18.0.0",
@@ -582,21 +394,16 @@
                 "react-hook-form": "^7.55.0",
                 "superstruct": ">=0.12.0",
                 "typanion": "^3.3.2",
+                "typebox": "^1.0.0",
                 "valibot": ">=0.31.0 || ^1.0.0-beta.4 || ^1.0.0-rc",
                 "vest": ">=6.0.0",
                 "yup": "^1.0.0",
                 "zod": "^3.25.0 || ^4.0.0"
             },
             "peerDependenciesMeta": {
-                "@sinclair/typebox": {
-                    "optional": true
-                },
                 "@standard-schema/spec": {
                     "optional": true
                 },
-                "@typeschema/main": {
-                    "optional": true
-                },
                 "@vinejs/vine": {
                     "optional": true
                 },
@@ -648,6 +455,9 @@
                 "typanion": {
                     "optional": true
                 },
+                "typebox": {
+                    "optional": true
+                },
                 "valibot": {
                     "optional": true
                 },
@@ -662,6 +472,12 @@
                 }
             }
         },
+        "node_modules/@isaacs/nonrecursive-glob-match": {
+            "version": "1.1.0",
+            "resolved": "https://registry.npmjs.org/@isaacs/nonrecursive-glob-match/-/nonrecursive-glob-match-1.1.0.tgz",
+            "integrity": "sha512-GPm/Dbvk5RLmhRnxXIa7nTpK0xtl4E0wj0MslsuNiJ1FIROU+2+9lgUC/dgF7Ey4QCWhfEsgxilMRMCdHPfDfw==",
+            "license": "BlueOak-1.0.0"
+        },
         "node_modules/@jridgewell/gen-mapping": {
             "version": "0.3.13",
             "resolved": "https://registry.npmjs.org/@jridgewell/gen-mapping/-/gen-mapping-0.3.13.tgz",
@@ -683,9 +499,9 @@
             }
         },
         "node_modules/@jridgewell/resolve-uri": {
-            "version": "3.1.2",
-            "resolved": "https://registry.npmjs.org/@jridgewell/resolve-uri/-/resolve-uri-3.1.2.tgz",
-            "integrity": "sha512-bRISgCIjP20/tbWSPWMEi54QVPRZExkuD9lJL+UIxUKtwVJA8wW1Trb1jMs1RFXo1CBTNZ/5hpC9QvmKWdopKw==",
+            "version": "3.1.3",
+            "resolved": "https://registry.npmjs.org/@jridgewell/resolve-uri/-/resolve-uri-3.1.3.tgz",
+            "integrity": "sha512-lhTtjtoEArWBjismtfS761S9Hlyn+nIZqOZVYoZ1Xn82PMNMVnk+jj/NhC4fAXGTs7ydONcJiR5vyQBTMDu27g==",
             "license": "MIT",
             "engines": {
                 "node": ">=6.0.0"
@@ -708,9 +524,9 @@
             }
         },
         "node_modules/@oxc-project/types": {
-            "version": "0.155.0",
-            "resolved": "https://registry.npmjs.org/@oxc-project/types/-/types-0.155.0.tgz",
-            "integrity": "sha512-SeE8JPwW1xs1tHeNycjUtUBdhorRa8o4jlvjwk49R7/Z291i+4DQa7JJIgOm/TaYQZx+QrPQbVJ/9c8dMIZN8Q==",
+            "version": "0.160.0",
+            "resolved": "https://registry.npmjs.org/@oxc-project/types/-/types-0.160.0.tgz",
+            "integrity": "sha512-gw4k9syEmnckbOgw2A2FU1TBDdX9hfwV9jEn/uio65pguPzwWiXQS3OIJDMEhv9m06tj9XiEe6RoD0YA+LgreA==",
             "dev": true,
             "license": "MIT",
             "funding": {
@@ -718,9 +534,9 @@
             }
         },
         "node_modules/@oxlint/binding-android-arm-eabi": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm-eabi/-/binding-android-arm-eabi-1.89.0.tgz",
-            "integrity": "sha512-Pflpba5F3gRAQ12sWglRxvWTHEdAusNDvmi4Y5N1T5SY1AGkM7AixOnET8qkrnLJ/F32qAlNokO6eCknT8tmnw==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm-eabi/-/binding-android-arm-eabi-1.95.0.tgz",
+            "integrity": "sha512-hJna6w3COWJjfMPxomjZL82klTdrITm56PEpCsfO/xMkzQw/fNtJWauQ/YEwQqVttj0L5vDIa8rCcuhfAE3L4w==",
             "cpu": [
                 "arm"
             ],
@@ -735,9 +551,9 @@
             }
         },
         "node_modules/@oxlint/binding-android-arm64": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm64/-/binding-android-arm64-1.89.0.tgz",
-            "integrity": "sha512-dYmyD1x7LaPlb79vZWUcpTShk8dI9z1I+IubtqrBxWNJaDhQdPHwcsvg7q5StTU4xWyd9AwPfLaTYFZY8NZgtQ==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-android-arm64/-/binding-android-arm64-1.95.0.tgz",
+            "integrity": "sha512-uAIGZQ9uJVUeogeWOSboI3F7twOuM4mNuZcHXD9+LdYLcWp7J6kbtRUXJ6GVqcs5E0Cjb4emmSBK9FNrkGuhqQ==",
             "cpu": [
                 "arm64"
             ],
@@ -752,9 +568,9 @@
             }
         },
         "node_modules/@oxlint/binding-darwin-arm64": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-arm64/-/binding-darwin-arm64-1.89.0.tgz",
-            "integrity": "sha512-Z/oxOPiIqiS7fItRdxaaOEC+6GD3OpGi0IxoR0dMefzQHolsKLzScw2DNcu/5gUPok3tv+G9mslvYB5bo3i0qg==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-arm64/-/binding-darwin-arm64-1.95.0.tgz",
+            "integrity": "sha512-Ogh1vfHO5vshKRop/He46r+WqC5BTqonYwhB4fp9e2gvOFvg1Xi6XsHTuM/lBSH85ZcaG+DS99EMAy9GcwDong==",
             "cpu": [
                 "arm64"
             ],
@@ -769,9 +585,9 @@
             }
         },
         "node_modules/@oxlint/binding-darwin-x64": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-x64/-/binding-darwin-x64-1.89.0.tgz",
-            "integrity": "sha512-eAjTkHSjAxrdCPJxO6y5sPQL5pYLKb2kvxZz9UU7tXnOZk9I/HLtkvx9S7GHY883k+AmL/eC7mqFt+w7WCwk0w==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-darwin-x64/-/binding-darwin-x64-1.95.0.tgz",
+            "integrity": "sha512-kTrE1xfpQUBMMS50Ws6KY92N8OsJ8LE6JqxKqkHEY3KdsmguQ6kKVGSjzyt1HLwsSi0fQCvNRog8YRBBovD1AA==",
             "cpu": [
                 "x64"
             ],
@@ -786,9 +602,9 @@
             }
         },
         "node_modules/@oxlint/binding-freebsd-x64": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-freebsd-x64/-/binding-freebsd-x64-1.89.0.tgz",
-            "integrity": "sha512-0lNCA9Tl1n1FKpqy2/9ckp0kIuSrtJ/l9bMRgaEhOtM7TsOHshFuwOcvW8oA9teXLMOJT61LjEKWiaHDFGxF/w==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-freebsd-x64/-/binding-freebsd-x64-1.95.0.tgz",
+            "integrity": "sha512-ho7E1VCInK0VnpneRaI1BEpe1ceJE8VjxP2O9THWdReV6bth1Q4+80kYVGGK47mHRyZ2NGztQZ2dWRo6j1lavA==",
             "cpu": [
                 "x64"
             ],
@@ -803,9 +619,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm-gnueabihf": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.89.0.tgz",
-            "integrity": "sha512-OTFEvi9W+JczaZD1Caj17SGCoW8H7TE+fvx0D7ATEWa1Lohn91UMxFQ6r145SiGy/yCxeIwptMys/RAM7gSVSQ==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.95.0.tgz",
+            "integrity": "sha512-94afnouMHcnHr/OtRh07gG5LehC9M0GjiSoik3xxTtrmq6cWxXOTAhYlBtxa67u/GlycbnHlDoGJfYlTshcr/w==",
             "cpu": [
                 "arm"
             ],
@@ -820,9 +636,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm-musleabihf": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-1.89.0.tgz",
-            "integrity": "sha512-fRxgNHvBLswj6MrhW2uBq5UDhPRQlCbHeq/Nf8yuG9zOxhDsXqX/mi2PX1axgsQxMm88el7HLiJAzglAnflYxw==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm-musleabihf/-/binding-linux-arm-musleabihf-1.95.0.tgz",
+            "integrity": "sha512-LEeclqV1/fafxPgJWN21Bri6HBBBZpEFluq/ZH7Avvu9HjJh/XOn6WwogJqX9X7pG2aITZ2nRH39+sUKEQt2WA==",
             "cpu": [
                 "arm"
             ],
@@ -837,9 +653,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm64-gnu": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.89.0.tgz",
-            "integrity": "sha512-v9ENzHvwrQoYSWTtviH1pOYc7R9UovDxVofnck50cNmPihRRTcrg5X0UlRbLOZ7IVtxPOlh2hb7kDO+FpE8SfQ==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.95.0.tgz",
+            "integrity": "sha512-EpXpEQKmgtkvc6RyU84LM1e3CrVDWQkgghVzf1hMGgwjBzgKAJ/QntHgnzmu5cNeLBfa7GPCY+gGXxEll8Adcg==",
             "cpu": [
                 "arm64"
             ],
@@ -857,9 +673,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-arm64-musl": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.89.0.tgz",
-            "integrity": "sha512-vfffe8mQ484AzVadlUOFpgL+JDwhvs9hrzxTgQP1FVfi4ZEUUYeffXlzC9dFV7Dgnu5s/KrNKvfmG6HxBd/ISQ==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.95.0.tgz",
+            "integrity": "sha512-+96Md8c2BAgFp8nWHrUrpqba87DoU+HVJYIun6qA+QKFoeNd3xAWq1JYE6da4nVli9GgwRpfncfRePcgmQQaIQ==",
             "cpu": [
                 "arm64"
             ],
@@ -877,9 +693,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-ppc64-gnu": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.89.0.tgz",
-            "integrity": "sha512-Buonlp4hVS7RGNP5M7bPpGNQrenyzA2C64JcO/oz9C1c6dGOXJ7VEAnaiAMY7voou0JYyCJdvDVlFQc5DZX3DQ==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.95.0.tgz",
+            "integrity": "sha512-6yG99vsXct3Uv536w6Z1s03w2makRKnE0q3eJSmf+W/IwPmO56QLk8XUA6ebu/R5peCbJ67HmcWqACH+kg/6Bg==",
             "cpu": [
                 "ppc64"
             ],
@@ -897,9 +713,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-riscv64-gnu": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-1.89.0.tgz",
-            "integrity": "sha512-1eVwJJrJ3lYIPT+cm7BcBBZZXY6IQZP/oyonaruTor/MrVyWOpvnwt1oD5CLdsHg5aVBIxXodQSvt+1gK6ck5w==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-gnu/-/binding-linux-riscv64-gnu-1.95.0.tgz",
+            "integrity": "sha512-Eir0Z4ldh55AsQUqVDlLF4Pw3lSFXIdAl8ZNgU8tp/gTwT9JVCzWY0o3+ys9pCcpTN0vCqBwwuQfAUxzbIgvcQ==",
             "cpu": [
                 "riscv64"
             ],
@@ -917,9 +733,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-riscv64-musl": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-1.89.0.tgz",
-            "integrity": "sha512-fRQQsKUGShdEL5Fl9o9uhj3grkZbeXKLv0icQ5tspUCNYSDy8wzzEcP1WC2bKdTQ0rSszbKlO3iiHORxV22DLg==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-riscv64-musl/-/binding-linux-riscv64-musl-1.95.0.tgz",
+            "integrity": "sha512-ceRx+K2WJ7C3tIv+XjZS28oAoZ7DY29ZcWChPdXG5M100phI72FRDYwGRlWZEeDfmkROnarLTMKnnrQAtsC42Q==",
             "cpu": [
                 "riscv64"
             ],
@@ -937,9 +753,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-s390x-gnu": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.89.0.tgz",
-            "integrity": "sha512-dEtYjIy6+fHcjKklsmtmMkZRhwHr2UbzjmpvuPtQYSeN9awQ2hx5JLms5Wvri+8P/NZtD8v5hfgHALUql+/Ycg==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.95.0.tgz",
+            "integrity": "sha512-WbD3sM08ZDk2QE6060wK/omihQKbRm+LVzKIg4W5zNTbEhYJChciqX49UZuqW59RGF+wBUxzAup7egUIESTjUA==",
             "cpu": [
                 "s390x"
             ],
@@ -957,9 +773,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-x64-gnu": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.89.0.tgz",
-            "integrity": "sha512-hqjwIj5KOYM8Wjef/p7IruNi1iByLhSzbMBk62y22P/E8q7Jj0Pp+DeUTKTRYyZYCDtU1wEGlnWOnttHbyNIww==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.95.0.tgz",
+            "integrity": "sha512-F4ST2ZkFIiLL9OKyRCyC0KQQpwM5WIv0GTcMiZuYVa6xSRJHR05iVRqst+arOVudEPkhP47EnbuoC9UfVCYDyg==",
             "cpu": [
                 "x64"
             ],
@@ -977,9 +793,9 @@
             }
         },
         "node_modules/@oxlint/binding-linux-x64-musl": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-musl/-/binding-linux-x64-musl-1.89.0.tgz",
-            "integrity": "sha512-iAQN3e6o9UgUCcdGwqRx/jYcKbG3HK7ur3rH6lTqVcQeNGZ85AeWIg6cgn/edwFQ0ofEZZItMwkzyCVTahnvEA==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-linux-x64-musl/-/binding-linux-x64-musl-1.95.0.tgz",
+            "integrity": "sha512-hEpYDZatpuxLrWlTlkwhHZ1e8QkL02aFS55BPQX1XA9iOd+yUEADGFF1iY6z+xkw6RkpzXFrtnDFe4/JNOLSRA==",
             "cpu": [
                 "x64"
             ],
@@ -997,9 +813,9 @@
             }
         },
         "node_modules/@oxlint/binding-openharmony-arm64": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-openharmony-arm64/-/binding-openharmony-arm64-1.89.0.tgz",
-            "integrity": "sha512-MNxjEByz3N/7Q4qFQuPWvc14TpN9LoD3pECEDsJTZbP/wyB7U+hduUXEl7QAbbgVezFwsb9sWtNUO6XVBndOhg==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-openharmony-arm64/-/binding-openharmony-arm64-1.95.0.tgz",
+            "integrity": "sha512-+JwIH9/uLgQXfxBvOAKzvp616m5i0fBR5ELEBHm5D+++fStBZ+74T7YW4xBpX13zNU2blr52Swoe3GTF1JyqRg==",
             "cpu": [
                 "arm64"
             ],
@@ -1014,9 +830,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-arm64-msvc": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.89.0.tgz",
-            "integrity": "sha512-xxe+i9wfuFso/VnoL4mfj0UlzE+cfCFiUB06vkXCMyQdgVVmItF5FfAF4tATAktSU6uHruWR+FjqvAT9cHZZzg==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.95.0.tgz",
+            "integrity": "sha512-pzJgcp3WkOSchukg5y5pn5mVIQ6P83RDI79YJ9gQZKed1pOgjhrmlc5AMizjuq6/P8VifhxzBsMqYI6LLjO2TA==",
             "cpu": [
                 "arm64"
             ],
@@ -1031,9 +847,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-ia32-msvc": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-1.89.0.tgz",
-            "integrity": "sha512-saFy07cO94E664glwgLmKLI40HgTL1PY86y4T6+ud4niX4H0Kdqjcmqmjps7mQNdBytV5guGbXDdyQtRfeLbLA==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-ia32-msvc/-/binding-win32-ia32-msvc-1.95.0.tgz",
+            "integrity": "sha512-54MeQvLRXkJqF1nEFs7wb73SrnurZJQy9fVK4NdEwumNKVwyUUxpGHhvfDMIY2NqJZS7kz0pY9uVty5664Gt1Q==",
             "cpu": [
                 "ia32"
             ],
@@ -1048,9 +864,9 @@
             }
         },
         "node_modules/@oxlint/binding-win32-x64-msvc": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.89.0.tgz",
-            "integrity": "sha512-hLFJ/o0f/dTJh/EW0vmcbREYSQO9tYgfiAAlsOkiLFiJuRRWvYtFELUXN5o2ijpSo/tlO1n+YlWN58tZwPG18A==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/@oxlint/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.95.0.tgz",
+            "integrity": "sha512-I/Fn+Fed1qzb1k2uRjMe2VRtRN1+ZObyU+E76B6v/Ul3Z6JdeAW5zBHSe0n5d8a0ZyU4iorzVy0Rw9LYgo3MSQ==",
             "cpu": [
                 "x64"
             ],
@@ -1065,13 +881,13 @@
             }
         },
         "node_modules/@playwright/test": {
-            "version": "1.64.1",
-            "resolved": "https://registry.npmjs.org/@playwright/test/-/test-1.64.1.tgz",
-            "integrity": "sha512-IaYGml/nSOiZWROfPtuIL7neuu9qDOZ3TNvNljUIrhDMxiGTgPjzj/g9p9RxpS2tSepPDRY+UwAaEeiKtUvIAg==",
+            "version": "1.65.1",
+            "resolved": "https://registry.npmjs.org/@playwright/test/-/test-1.65.1.tgz",
+            "integrity": "sha512-y+NCIRm2LvY4slUVWvGh1nujJ8RF/hEisIsq2mtUPgdQC4L701bq5hZGMhrpeXjACvwvO9tj5dJqhvM6TP9lbw==",
             "dev": true,
             "license": "Apache-2.0",
             "dependencies": {
-                "playwright": "1.64.1"
+                "playwright": "1.65.1"
             },
             "bin": {
                 "playwright": "cli.js"
@@ -2036,9 +1852,9 @@
             "license": "MIT"
         },
         "node_modules/@rolldown/binding-android-arm-eabi": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm-eabi/-/binding-android-arm-eabi-1.2.15.tgz",
-            "integrity": "sha512-aLcgK9gIJ3YRvrrtfSBbRa27F5WrpiTaPulnFpsHPxpUHgFlSgnU4854MHwoRGEBhfRJDWCS2WQ7lIjskE9Olw==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm-eabi/-/binding-android-arm-eabi-1.3.4.tgz",
+            "integrity": "sha512-xCW8CkL/ualx/SbYqeG9iK87lJCZGDQ0soE+kaORJ0Bd+pHALyE4qK7BStmEAyYWLEzZ3/biSIpA6/7GDFvzIg==",
             "cpu": [
                 "arm"
             ],
@@ -2053,9 +1869,9 @@
             }
         },
         "node_modules/@rolldown/binding-android-arm64": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm64/-/binding-android-arm64-1.2.15.tgz",
-            "integrity": "sha512-xD7DdZCrbThKuxNg7ooQmvp07ys4J/pnSEMTG3/OdOWl6daC67m/Q4fL78sRHMxTH/N4fGUbYhcPM0MF5WFHkg==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-android-arm64/-/binding-android-arm64-1.3.4.tgz",
+            "integrity": "sha512-5lifIO+b/prcM9sx/bkPN4w6UEToEfQ3gjhx0+0neuL+dkYskI792CfAq03T51jc8JFcaYXs2hi3l8RjiH/VWQ==",
             "cpu": [
                 "arm64"
             ],
@@ -2070,9 +1886,9 @@
             }
         },
         "node_modules/@rolldown/binding-darwin-arm64": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-arm64/-/binding-darwin-arm64-1.2.15.tgz",
-            "integrity": "sha512-m2WuQ6r0B4OTYxyPpNLtXaMRbRDUbG8YQV2Q3KTdSSK8Th6KHCnC8jVCJt8bvYeSB5WivkkNbc85mKadaSdOxA==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-arm64/-/binding-darwin-arm64-1.3.4.tgz",
+            "integrity": "sha512-RCgxTI4AJQxhVF//BI3ImQOsXTHrF4Eg+f99jBy8WoETA2kSEGFxpnrVmW0leQq/2aBR4R5AC6csmy3rc66e3Q==",
             "cpu": [
                 "arm64"
             ],
@@ -2087,9 +1903,9 @@
             }
         },
         "node_modules/@rolldown/binding-darwin-x64": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-x64/-/binding-darwin-x64-1.2.15.tgz",
-            "integrity": "sha512-5RtnsHM36nodM9WbMy+zip0LGS/G+y5wro5RHrpOlr4ac24+1zSi9kiV2MP1myZeZ/ifEHfulQcWjnAXzc2C2A==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-darwin-x64/-/binding-darwin-x64-1.3.4.tgz",
+            "integrity": "sha512-zNPJVVPUaDEj+L0lImoK3rFv2b+Z5gNijI6DWu/fcD3/1TfmRXKb9ZyxbSN+2AhlctqjbNzUvCsMa+EBhnEM4Q==",
             "cpu": [
                 "x64"
             ],
@@ -2104,9 +1920,9 @@
             }
         },
         "node_modules/@rolldown/binding-freebsd-x64": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-freebsd-x64/-/binding-freebsd-x64-1.2.15.tgz",
-            "integrity": "sha512-g3l09pyFqhu+135JKkbkwiKGQmwU5hUMUPJ4VdBADvuqR8d33L6H578rh8m7rtxbdp+VmX/+nzI7nvhSZlzpUQ==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-freebsd-x64/-/binding-freebsd-x64-1.3.4.tgz",
+            "integrity": "sha512-upP6g7ZIRy5by1RDQ/EphHIdJ5xK0eUD7sUgfZFWJ49s4XdbYsIvIlAPtrFpayR70Hhf9J22lb4Pm8/9FhrZmg==",
             "cpu": [
                 "x64"
             ],
@@ -2121,9 +1937,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-arm-gnueabihf": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.2.15.tgz",
-            "integrity": "sha512-nIe3VugI97nGQtspPxDqA4sXMUpeiocKIP/CqpY/u/vgbT+alX+cVxu1C/oVBPKg4feNTmYovE91v4DgXvXNwQ==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm-gnueabihf/-/binding-linux-arm-gnueabihf-1.3.4.tgz",
+            "integrity": "sha512-SAX5C5+poMLCxu8dkPF6h5yst40rkzs+9Y3cbPn2OFSydmHjAEprrGi64zGgnYyPIVZfdGUFqJ2fJbfbnHI+mA==",
             "cpu": [
                 "arm"
             ],
@@ -2138,9 +1954,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-arm64-gnu": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.2.15.tgz",
-            "integrity": "sha512-iTBjXx+B5QSvgI89lJfmqh4wTh8NabR1YZIIN3hNx4zSG0EVfVqkOvLulNpG4251pbd6/IAmZ/LefVk1Y4rPhw==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-gnu/-/binding-linux-arm64-gnu-1.3.4.tgz",
+            "integrity": "sha512-nwHqdlRZS6GWBef3dG5/pMY6RNTBBUjj7s0Da+m6xsFpe7jx6IC46SLZcCu8f46JOfCovZmwnrz51EzGE+7Fyw==",
             "cpu": [
                 "arm64"
             ],
@@ -2158,9 +1974,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-arm64-musl": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.2.15.tgz",
-            "integrity": "sha512-uN26XOnVR7rqQupG3V9oAG2EGGatWjcJHOeDOHUFCh4TBWmP2tHTFoVN13aYbwfm0aHqJAEmcwhAu6sooIjfqQ==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-arm64-musl/-/binding-linux-arm64-musl-1.3.4.tgz",
+            "integrity": "sha512-Gr78X2ur/AgLCkmZgHffk/FerIX8S5zb/eII4bCcvJo0ANzeXhTShahdNbpnY6bpiszIAgIfiuKS9ziziWsamw==",
             "cpu": [
                 "arm64"
             ],
@@ -2178,9 +1994,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-ppc64-gnu": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.2.15.tgz",
-            "integrity": "sha512-9nWkcdd+H+XhaA3fQIwpHnKIrfx/PQ6rO0pivr78Og07tXlUlctBBJoEYLPfhTmCR/QxEVdn6uPjHV5SymPhdw==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-ppc64-gnu/-/binding-linux-ppc64-gnu-1.3.4.tgz",
+            "integrity": "sha512-o9Wcn8nWrsQasaBRYM4d//FwhlBsTJYWkPVlhlt6FwzpwEoovY4IopRZjk5Fq3+ntRuSDORJjF/nA8sFeF2q6w==",
             "cpu": [
                 "ppc64"
             ],
@@ -2198,9 +2014,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-s390x-gnu": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.2.15.tgz",
-            "integrity": "sha512-Ggh0ciFjLwIusLSLz7LZYEaGdxOAUJXI+Qu5JCbhPJJHEt8vP+IjRATTJheiJsdzzTYgUiHUiw3X1Ea3ZpMBdA==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-s390x-gnu/-/binding-linux-s390x-gnu-1.3.4.tgz",
+            "integrity": "sha512-UDWu4jkVcx2kiBKm3Ec//4lVCbeTWj8gmJ9SyLWCdLWtTlyq7fQVeVV/14nXvRtSLErvJ2+yA/Ux5taS31Y17Q==",
             "cpu": [
                 "s390x"
             ],
@@ -2218,9 +2034,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-x64-gnu": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.2.15.tgz",
-            "integrity": "sha512-FHg60rS6DBePAYZ9X9F67x+JObFdmgn6tupA1C/a3B+CufFmTD4mX+e8M75tCiAO3foR/6xwVBI0KQiI7sn/rw==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-gnu/-/binding-linux-x64-gnu-1.3.4.tgz",
+            "integrity": "sha512-W9mGtTa0w4fWh8RLMNPyaEhhcuqUfO07Q4I1bBc4PDMNg7gQSw0yPQNQ3D0qwbkXwxbyL4YrIzc8n6k1vuFExQ==",
             "cpu": [
                 "x64"
             ],
@@ -2238,9 +2054,9 @@
             }
         },
         "node_modules/@rolldown/binding-linux-x64-musl": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-musl/-/binding-linux-x64-musl-1.2.15.tgz",
-            "integrity": "sha512-/cvV/7v5VGz/moiz0XKRj2dE8DzsKyhIu1KpOvJGPjRywg3yscON889UGvAe8zfiJLHup7VLjBduoGWi3HusWQ==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-linux-x64-musl/-/binding-linux-x64-musl-1.3.4.tgz",
+            "integrity": "sha512-8B+ofyQZ7/aCmkqnyMonPr5zKLqMVNczhRGFNtdIuItiwNn8iQWJawMq2E58r7bxD1XEbtRRsULY/eCWwZQ01Q==",
             "cpu": [
                 "x64"
             ],
@@ -2258,9 +2074,9 @@
             }
         },
         "node_modules/@rolldown/binding-openharmony-arm64": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-openharmony-arm64/-/binding-openharmony-arm64-1.2.15.tgz",
-            "integrity": "sha512-MyzC5Hrv/sm+Z7TSGKP/j8001RO2xQm1zOpCNVL4j0cY/VhBZviludA2YFQ7i4lH6ZAXxQm0lcMdBzM+99mE7w==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-openharmony-arm64/-/binding-openharmony-arm64-1.3.4.tgz",
+            "integrity": "sha512-TlD0FSZaC7o2B4NCe9V5N11ugTnhzTM9ksj4sgRLvrKosDzjEkvlsTX3ehkw4ZlPv8AADimZZTvJGEa16pfXug==",
             "cpu": [
                 "arm64"
             ],
@@ -2274,10 +2090,27 @@
                 "node": "^20.19.0 || >=22.12.0"
             }
         },
+        "node_modules/@rolldown/binding-wasm32-wasi": {
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-wasm32-wasi/-/binding-wasm32-wasi-1.3.4.tgz",
+            "integrity": "sha512-jwO8P3o53ygo7b5061B7BeaJ1BGv3BKZ6jroFdw/01qWry7Z+qNBlDvulzbTle5s/A0Fc1FRgsTxrke9DvsSbA==",
+            "cpu": [
+                "wasm32"
+            ],
+            "dev": true,
+            "license": "MIT",
+            "optional": true,
+            "dependencies": {
+                "@oxc-project/types": "0.160.0"
+            },
+            "engines": {
+                "node": "^20.19.0 || ^22.13.0 || >=23.5.0"
+            }
+        },
         "node_modules/@rolldown/binding-win32-arm64-msvc": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.2.15.tgz",
-            "integrity": "sha512-+PgYiS+AH5omy6L45ZLxybasauJaj3M8buoT83D+nzPmCayXlxUV9hydhciCKVyIg0B/v0BtXPDE1uGqNwCPpg==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-arm64-msvc/-/binding-win32-arm64-msvc-1.3.4.tgz",
+            "integrity": "sha512-8adGMrNtrdzi2WD1ozhYapER59gD8Q/DV6SCKJlyG2HqULPdeQUBvMa33lTsiEYwIqTZUaIU2MmvPp5f1wbtXA==",
             "cpu": [
                 "arm64"
             ],
@@ -2292,9 +2125,9 @@
             }
         },
         "node_modules/@rolldown/binding-win32-x64-msvc": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.2.15.tgz",
-            "integrity": "sha512-HFZd2QNQYn1JbIi+Hpd7H+r/lkWxcfIu28nirZ6eCn2LafuvmExMlb/P96Sfx5tf7pPArw39IdhmCF8vmV+NhQ==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/@rolldown/binding-win32-x64-msvc/-/binding-win32-x64-msvc-1.3.4.tgz",
+            "integrity": "sha512-rIMjtESdXJCIoOiUTroQ1Y1rjVDZkuUVRUxs3APX2vNv175D7TDWvzdELiIhzGq9cUNUFat+co+PTmPHPqSREg==",
             "cpu": [
                 "x64"
             ],
@@ -2309,9 +2142,9 @@
             }
         },
         "node_modules/@rolldown/pluginutils": {
-            "version": "1.0.1",
-            "resolved": "https://registry.npmjs.org/@rolldown/pluginutils/-/pluginutils-1.0.1.tgz",
-            "integrity": "sha512-2j9bGt5Jh8hj+vPtgzPtl72j0yRxHAyumoo6TNfAjsLB04UtpSvPbPcDcBMxz7n+9CYB0c1GxQFxYRg2jimqGw==",
+            "version": "1.1.1",
+            "resolved": "https://registry.npmjs.org/@rolldown/pluginutils/-/pluginutils-1.1.1.tgz",
+            "integrity": "sha512-glFIJDvLNDtJhT9qrMFWLPbvS+skxgt4L0K8Ei2YtnhPysAJnsI7nyxSJxKj4ADeKX0OLjC4ntRkwpLOoS3rwA==",
             "dev": true,
             "license": "MIT"
         },
@@ -2322,47 +2155,47 @@
             "license": "MIT"
         },
         "node_modules/@tailwindcss/node": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/node/-/node-4.3.3.tgz",
-            "integrity": "sha512-/T8IKEsf9VTU6tLjgC7+sv2mOPtQxzE2jMw7u4Tt40Tx+QSZxpzh95/H6cMKoja9XuW7iMdLJYBB0o9G1CaAgg==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/node/-/node-4.3.5.tgz",
+            "integrity": "sha512-yT53FzV4ke0cr/BguDxhWMpm5MJu1O2muzk+tKw6lKHjODAsYArBbWwFbJiaksfzFv1tpkO9QHGzmfs1hJT66g==",
             "license": "MIT",
             "dependencies": {
                 "@jridgewell/remapping": "^2.3.5",
-                "enhanced-resolve": "^5.24.1",
+                "enhanced-resolve": "^5.24.5",
                 "jiti": "^2.7.0",
-                "lightningcss": "1.32.0",
-                "magic-string": "^0.30.21",
+                "lightningcss": "1.33.0",
+                "magic-string": "^1.1.0",
                 "source-map-js": "^1.2.1",
-                "tailwindcss": "4.3.3"
+                "tailwindcss": "4.3.5"
             }
         },
         "node_modules/@tailwindcss/oxide": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide/-/oxide-4.3.3.tgz",
-            "integrity": "sha512-krXjAikiaFSPaK/FkAQT5UTx3VormQaiZ5hBFlJZ9UFQGB/rwg1MZIhHAG9smMQRTdyJxP6Qt5MwMtdyU5FWrA==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide/-/oxide-4.3.5.tgz",
+            "integrity": "sha512-PynqGLZsZvwM9tqD/CUxkOIfyd6K5elZ2MooauzJryP/UqXYgi3yYbtt3N0Xe+MHV/eFKPFQCEfIKAqlAS1CBg==",
             "license": "MIT",
             "engines": {
                 "node": ">= 20"
             },
             "optionalDependencies": {
-                "@tailwindcss/oxide-android-arm64": "4.3.3",
-                "@tailwindcss/oxide-darwin-arm64": "4.3.3",
-                "@tailwindcss/oxide-darwin-x64": "4.3.3",
-                "@tailwindcss/oxide-freebsd-x64": "4.3.3",
-                "@tailwindcss/oxide-linux-arm-gnueabihf": "4.3.3",
-                "@tailwindcss/oxide-linux-arm64-gnu": "4.3.3",
-                "@tailwindcss/oxide-linux-arm64-musl": "4.3.3",
-                "@tailwindcss/oxide-linux-x64-gnu": "4.3.3",
-                "@tailwindcss/oxide-linux-x64-musl": "4.3.3",
-                "@tailwindcss/oxide-wasm32-wasi": "4.3.3",
-                "@tailwindcss/oxide-win32-arm64-msvc": "4.3.3",
-                "@tailwindcss/oxide-win32-x64-msvc": "4.3.3"
+                "@tailwindcss/oxide-android-arm64": "4.3.5",
+                "@tailwindcss/oxide-darwin-arm64": "4.3.5",
+                "@tailwindcss/oxide-darwin-x64": "4.3.5",
+                "@tailwindcss/oxide-freebsd-x64": "4.3.5",
+                "@tailwindcss/oxide-linux-arm-gnueabihf": "4.3.5",
+                "@tailwindcss/oxide-linux-arm64-gnu": "4.3.5",
+                "@tailwindcss/oxide-linux-arm64-musl": "4.3.5",
+                "@tailwindcss/oxide-linux-x64-gnu": "4.3.5",
+                "@tailwindcss/oxide-linux-x64-musl": "4.3.5",
+                "@tailwindcss/oxide-wasm32-wasi": "4.3.5",
+                "@tailwindcss/oxide-win32-arm64-msvc": "4.3.5",
+                "@tailwindcss/oxide-win32-x64-msvc": "4.3.5"
             }
         },
         "node_modules/@tailwindcss/oxide-android-arm64": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-android-arm64/-/oxide-android-arm64-4.3.3.tgz",
-            "integrity": "sha512-Y85A2gmPSkl5Ve5qR86GL4HT509cFqQh1aes9p3sSkyTPwt0Pppf3GkwGe4JPACcRYjgJIEhQgM6dBClnr0NYw==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-android-arm64/-/oxide-android-arm64-4.3.5.tgz",
+            "integrity": "sha512-Se0z5xMqcSQanJD1IYmO0cGpK3iv0fp3ZsIT7xRJZ1Da5PghvNoc46zz4jIQn+aan3dV9T8AermFNN9QPmsh0Q==",
             "cpu": [
                 "arm64"
             ],
@@ -2376,9 +2209,9 @@
             }
         },
         "node_modules/@tailwindcss/oxide-darwin-arm64": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-darwin-arm64/-/oxide-darwin-arm64-4.3.3.tgz",
-            "integrity": "sha512-BiaWatpBcERQFDlOjRDpIVXuFK5PJez5SA4JMg6VYZdBYU+qKfV/vqjcIs+IYmtitf1xYQZTwXvU/8y4lfZUGw==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-darwin-arm64/-/oxide-darwin-arm64-4.3.5.tgz",
+            "integrity": "sha512-UPrgTDuUbvmqGMZuCnmI3FKee/tYKzKdp00/kuB4oSGB213VYg8QTdF7lVhnPoBXq/mIfJ+ILoBFqNOboWcMwQ==",
             "cpu": [
                 "arm64"
             ],
@@ -2392,9 +2225,9 @@
             }
         },
         "node_modules/@tailwindcss/oxide-darwin-x64": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-darwin-x64/-/oxide-darwin-x64-4.3.3.tgz",
-            "integrity": "sha512-fAeUqfV5ndhxRwai8cXGzdLvul9utWOmeTkv69unv4ZXixjn61Z+p9lCWdwOwA3TYboG3BwdVuN/RDjhBRl0mw==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-darwin-x64/-/oxide-darwin-x64-4.3.5.tgz",
+            "integrity": "sha512-E+p7HEtjI0b8D7kbbWxH067cGui6d4c79COGko9fAPVE3rwc1E7ld2HFCbaG86AOGWS5VKQYqZOaf38ya4uxTQ==",
             "cpu": [
                 "x64"
             ],
@@ -2408,9 +2241,9 @@
             }
         },
         "node_modules/@tailwindcss/oxide-freebsd-x64": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-freebsd-x64/-/oxide-freebsd-x64-4.3.3.tgz",
-            "integrity": "sha512-iyf5bV6+wnAlflVeEy7R25dupxTNECZN5QMI0qNT6eT+EgaGdZcKhGkr5SdoaWiLJ3spLqIY9VCeSGrwmtg4kw==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-freebsd-x64/-/oxide-freebsd-x64-4.3.5.tgz",
+            "integrity": "sha512-yWEWcWyAG7rWOcTpJTjdhQ3pcaFY2h+0bqTRfgU3G2fz87ZU3AKdvdZKhslD+kyHnjBUWKvNdRYwIYC5dI1tIg==",
             "cpu": [
                 "x64"
             ],
@@ -2424,9 +2257,9 @@
             }
         },
         "node_modules/@tailwindcss/oxide-linux-arm-gnueabihf": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-linux-arm-gnueabihf/-/oxide-linux-arm-gnueabihf-4.3.3.tgz",
-            "integrity": "sha512-aAYUprJAJQWWbRrPvtjdroZ56Md+JM8pMiopS6xGEwDfLhqj+2ver2p4nU4Mb3CRqcMmNBjo8KkUgcxhkzVQGQ==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-linux-arm-gnueabihf/-/oxide-linux-arm-gnueabihf-4.3.5.tgz",
+            "integrity": "sha512-WmeVjtJhZlr+smpqcdR2kQkkn6arHIJnUIBxTO2EJcTLGY1ecVXNo2hbSn8xc0IH2aEtys936iMWKGyj0GaKnA==",
             "cpu": [
                 "arm"
             ],
@@ -2440,9 +2273,9 @@
             }
         },
         "node_modules/@tailwindcss/oxide-linux-arm64-gnu": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-linux-arm64-gnu/-/oxide-linux-arm64-gnu-4.3.3.tgz",
-            "integrity": "sha512-nDxldcEENOxZRzC2uu9jrutZdAAQtb+8WWDCSnWL1zvBk1+FN+x6MtDViPB5AJMfttVCUhehGWus3XBPgatM/w==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-linux-arm64-gnu/-/oxide-linux-arm64-gnu-4.3.5.tgz",
+            "integrity": "sha512-DTCSyucc6ShMp1QMqV5R94Z7xlgNgUzkGmFF1rL5HH2Qjy4eSmEqy+YLGkqqYvWa4sILtgrBt1JjRKbneQtiFQ==",
             "cpu": [
                 "arm64"
             ],
@@ -2459,9 +2292,9 @@
             }
         },
         "node_modules/@tailwindcss/oxide-linux-arm64-musl": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-linux-arm64-musl/-/oxide-linux-arm64-musl-4.3.3.tgz",
-            "integrity": "sha512-Md44bD6veX/PC5iyF8cDVnw4HBIANZepRZZ7a8DQOvkfo5WUBwcp6iAuCUz23u+4SUkhJlD3eL7hNdW8ezd/kA==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-linux-arm64-musl/-/oxide-linux-arm64-musl-4.3.5.tgz",
+            "integrity": "sha512-H9lsvO4x9E4nE4Hi8h7NHHw0O/kcVSu+iOyFHNGdYzazGgDjFHZbE6S3hQ8kMcbNXSBlMdNi67LV5EVqtpaJtw==",
             "cpu": [
                 "arm64"
             ],
@@ -2478,9 +2311,9 @@
             }
         },
         "node_modules/@tailwindcss/oxide-linux-x64-gnu": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-linux-x64-gnu/-/oxide-linux-x64-gnu-4.3.3.tgz",
-            "integrity": "sha512-tx7us1muwOKAKWao2v/GaafFeQboE6aj88vC6ziN2NCGcRm8gWUhwjzg+YdVB1e4boAtdtma4L43onunI6NS4w==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-linux-x64-gnu/-/oxide-linux-x64-gnu-4.3.5.tgz",
+            "integrity": "sha512-4uxQvtBvPuIdl13WfUBj9xMZHH14PtHZ8OZdtLmdyDtG66sCa1t599NZT+jagkUzRtWhuul1qRZQ1nAJscXN5g==",
             "cpu": [
                 "x64"
             ],
@@ -2497,9 +2330,9 @@
             }
         },
         "node_modules/@tailwindcss/oxide-linux-x64-musl": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-linux-x64-musl/-/oxide-linux-x64-musl-4.3.3.tgz",
-            "integrity": "sha512-SJxX60smvHgasZoBy11dX6YRjXJFovwWBoedhbQPOBzgFWBHGB+TVPWB9BxzR7TTxU8FQZAI2AyiNCMzFm8Img==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-linux-x64-musl/-/oxide-linux-x64-musl-4.3.5.tgz",
+            "integrity": "sha512-0JQAzs7jwbA7O6+z/adU+Jk3AXwsu3npAhtr5escXS7TqEqWcaDV7qHuI+0Vy/KQRuVGnLQREcSJWYauyV3oqg==",
             "cpu": [
                 "x64"
             ],
@@ -2516,9 +2349,9 @@
             }
         },
         "node_modules/@tailwindcss/oxide-wasm32-wasi": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-wasm32-wasi/-/oxide-wasm32-wasi-4.3.3.tgz",
-            "integrity": "sha512-jx1+rPhY/5Ympkktd656HBWEBLxP7dH06losBLjjf5vgCODXvi9KhtftWcMIwTFIDqBr7cRnQkdLnAG+IOlGvQ==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-wasm32-wasi/-/oxide-wasm32-wasi-4.3.5.tgz",
+            "integrity": "sha512-OJhFmlEfdzMr+avACdi40RPtnkW0B6hXyxL/8r+tnEHBWZji36CYRjEXrrvgBmaYsD3oEOBqwYFRKsYvzFe7Bw==",
             "bundleDependencies": [
                 "@napi-rs/wasm-runtime",
                 "@emnapi/core",
@@ -2527,35 +2360,32 @@
                 "@emnapi/wasi-threads",
                 "tslib"
             ],
-            "cpu": [
-                "wasm32"
-            ],
             "license": "MIT",
             "optional": true,
             "dependencies": {
-                "@emnapi/core": "^1.11.1",
-                "@emnapi/runtime": "^1.11.1",
-                "@emnapi/wasi-threads": "^1.2.2",
-                "@napi-rs/wasm-runtime": "^1.1.4",
-                "@tybys/wasm-util": "^0.10.2",
+                "@emnapi/core": "^1.11.3",
+                "@emnapi/runtime": "^1.11.3",
+                "@emnapi/wasi-threads": "^1.2.3",
+                "@napi-rs/wasm-runtime": "^1.2.2",
+                "@tybys/wasm-util": "^0.10.3",
                 "tslib": "^2.8.1"
             },
             "engines": {
-                "node": ">=14.0.0"
+                "node": "^20.19.0 || ^22.13.0 || >=23.5.0"
             }
         },
         "node_modules/@tailwindcss/oxide-wasm32-wasi/node_modules/@emnapi/core": {
-            "version": "1.11.1",
+            "version": "1.11.3",
             "inBundle": true,
             "license": "MIT",
             "optional": true,
             "dependencies": {
-                "@emnapi/wasi-threads": "1.2.2",
+                "@emnapi/wasi-threads": "1.2.3",
                 "tslib": "^2.4.0"
             }
         },
         "node_modules/@tailwindcss/oxide-wasm32-wasi/node_modules/@emnapi/runtime": {
-            "version": "1.11.1",
+            "version": "1.11.3",
             "inBundle": true,
             "license": "MIT",
             "optional": true,
@@ -2564,7 +2394,7 @@
             }
         },
         "node_modules/@tailwindcss/oxide-wasm32-wasi/node_modules/@emnapi/wasi-threads": {
-            "version": "1.2.2",
+            "version": "1.2.3",
             "inBundle": true,
             "license": "MIT",
             "optional": true,
@@ -2573,24 +2403,27 @@
             }
         },
         "node_modules/@tailwindcss/oxide-wasm32-wasi/node_modules/@napi-rs/wasm-runtime": {
-            "version": "1.1.4",
+            "version": "1.2.2",
             "inBundle": true,
             "license": "MIT",
             "optional": true,
             "dependencies": {
-                "@tybys/wasm-util": "^0.10.1"
+                "@tybys/wasm-util": "^0.10.3"
+            },
+            "engines": {
+                "node": "^20.19.0 || ^22.13.0 || >=23.5.0"
             },
             "funding": {
                 "type": "github",
                 "url": "https://github.com/sponsors/Brooooooklyn"
             },
             "peerDependencies": {
-                "@emnapi/core": "^1.7.1",
-                "@emnapi/runtime": "^1.7.1"
+                "@emnapi/core": "^1.7.1 || ^2.0.0-alpha.3",
+                "@emnapi/runtime": "^1.7.1 || ^2.0.0-alpha.3"
             }
         },
         "node_modules/@tailwindcss/oxide-wasm32-wasi/node_modules/@tybys/wasm-util": {
-            "version": "0.10.2",
+            "version": "0.10.3",
             "inBundle": true,
             "license": "MIT",
             "optional": true,
@@ -2605,9 +2438,9 @@
             "optional": true
         },
         "node_modules/@tailwindcss/oxide-win32-arm64-msvc": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-win32-arm64-msvc/-/oxide-win32-arm64-msvc-4.3.3.tgz",
-            "integrity": "sha512-3rc292Ca2ceK6Ulcc/bAVnTs/3nDtoPhyEKlgPv+yQJQi/JS/AMJlqzxvlDacL1nekbrcf6bTqp/jV4qgnPxNQ==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-win32-arm64-msvc/-/oxide-win32-arm64-msvc-4.3.5.tgz",
+            "integrity": "sha512-9o8jgthi+QE5eandnboiJT64VQfnIArfZzSTdgbhEK5aafdiu2jTW9Honi/mwYHxBZuH1vAC57IFyrh+0iK5Gg==",
             "cpu": [
                 "arm64"
             ],
@@ -2621,9 +2454,9 @@
             }
         },
         "node_modules/@tailwindcss/oxide-win32-x64-msvc": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-win32-x64-msvc/-/oxide-win32-x64-msvc-4.3.3.tgz",
-            "integrity": "sha512-yJ0pwIVc/nYeGoV02WtsN8KYyLQv7kyI2wDnkezyJlGGjkd4QLwDGAwl47YpPJeuI0M0ObaXGSPjvWDPeTPggw==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/oxide-win32-x64-msvc/-/oxide-win32-x64-msvc-4.3.5.tgz",
+            "integrity": "sha512-XiKFfIy1RWe7qK4WqByxNW7Oz1/nkOy8o/BWhHminyV1PmpUd8Eedj5v2A8h2kpqeVlz6xRnwk9Fr/ZXNLcZfg==",
             "cpu": [
                 "x64"
             ],
@@ -2637,25 +2470,25 @@
             }
         },
         "node_modules/@tailwindcss/postcss": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/@tailwindcss/postcss/-/postcss-4.3.3.tgz",
-            "integrity": "sha512-JTSZZGQi1AyKirbLN3azmjVzef92tcX7h+iSqPdaeStyFpGpDlKvvpxeOE8njhbUanbRwr3z8DyzhICWnMtQeg==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/@tailwindcss/postcss/-/postcss-4.3.5.tgz",
+            "integrity": "sha512-FAV37Tlx9wBiT/hkfgVD0Q6CWsP2oUX3lf28nrfjW8+ksILjnpuFulUqWDfNR4/ZiEHHDRBX8DUTzD1Rys687A==",
             "license": "MIT",
             "dependencies": {
                 "@alloc/quick-lru": "^5.2.0",
-                "@tailwindcss/node": "4.3.3",
-                "@tailwindcss/oxide": "4.3.3",
-                "postcss": "^8.5.16",
-                "tailwindcss": "4.3.3"
+                "@tailwindcss/node": "4.3.5",
+                "@tailwindcss/oxide": "4.3.5",
+                "postcss": "^8.5.25",
+                "tailwindcss": "4.3.5"
             }
         },
         "node_modules/@tanstack/react-store": {
-            "version": "0.11.2",
-            "resolved": "https://registry.npmjs.org/@tanstack/react-store/-/react-store-0.11.2.tgz",
-            "integrity": "sha512-oj5O5DmiMWE+ih+SioX2ayC1kbK7d3fpLx0B75fPJr9nY3zU+hoW010yr64qXsY/9fyiLVE2bn5mGNV3owm8RQ==",
+            "version": "0.11.4",
+            "resolved": "https://registry.npmjs.org/@tanstack/react-store/-/react-store-0.11.4.tgz",
+            "integrity": "sha512-JAQz7LcABVRbxZ6qCd4u/KqDaqBc1qmcOWz7XBTdav1Ib363HQdihCQF1A755nDhoi9VEd6UqZ5thWVKTwIIXw==",
             "license": "MIT",
             "dependencies": {
-                "@tanstack/store": "0.11.2",
+                "@tanstack/store": "0.11.3",
                 "use-sync-external-store": "^1.6.0"
             },
             "funding": {
@@ -2663,8 +2496,14 @@
                 "url": "https://github.com/sponsors/tannerlinsley"
             },
             "peerDependencies": {
+                "@types/react": "*",
                 "react": "^16.8.0 || ^17.0.0 || ^18.0.0 || ^19.0.0",
                 "react-dom": "^16.8.0 || ^17.0.0 || ^18.0.0 || ^19.0.0"
+            },
+            "peerDependenciesMeta": {
+                "@types/react": {
+                    "optional": true
+                }
             }
         },
         "node_modules/@tanstack/react-table": {
@@ -2688,9 +2527,9 @@
             }
         },
         "node_modules/@tanstack/store": {
-            "version": "0.11.2",
-            "resolved": "https://registry.npmjs.org/@tanstack/store/-/store-0.11.2.tgz",
-            "integrity": "sha512-sJ4mjol8uQsHV0gOJzzjwXfh2Fwm+Sz0+8deqiTm4jGbMdjzNSW+xZCFm0kUa870uhd8yi+DpKnZb5Kc4apa0Q==",
+            "version": "0.11.3",
+            "resolved": "https://registry.npmjs.org/@tanstack/store/-/store-0.11.3.tgz",
+            "integrity": "sha512-/Mt3h2Qe67HmRMc5SJ+8jM2Fp7O4fBbwOlS0ujUvx34KgAvkvdLSHrJatv0PJG5fbvlDsACTawMMY4ptCpVI8w==",
             "license": "MIT",
             "funding": {
                 "type": "github",
@@ -2762,9 +2601,9 @@
             }
         },
         "node_modules/@trivago/prettier-plugin-sort-imports": {
-            "version": "6.0.2",
-            "resolved": "https://registry.npmjs.org/@trivago/prettier-plugin-sort-imports/-/prettier-plugin-sort-imports-6.0.2.tgz",
-            "integrity": "sha512-3DgfkukFyC/sE/VuYjaUUWoFfuVjPK55vOFDsxD56XXynFMCZDYFogH2l/hDfOsQAm1myoU/1xByJ3tWqtulXA==",
+            "version": "6.0.3",
+            "resolved": "https://registry.npmjs.org/@trivago/prettier-plugin-sort-imports/-/prettier-plugin-sort-imports-6.0.3.tgz",
+            "integrity": "sha512-7UDc5sF67ahdvoXGjOEZbJPRuhKvCWbLKcb33kT0q2tKA1V2kaZ4j5+sPkpP4y9PPbzmmU4osfkqAE8zrATX3g==",
             "license": "Apache-2.0",
             "dependencies": {
                 "@babel/generator": "^7.28.0",
@@ -2772,8 +2611,8 @@
                 "@babel/traverse": "^7.28.0",
                 "@babel/types": "^7.28.0",
                 "javascript-natural-sort": "^0.7.1",
-                "lodash-es": "^4.17.21",
-                "minimatch": "^9.0.0",
+                "lodash-es": "^4.18.1",
+                "minimatch": "^11.0.8",
                 "parse-imports-exports": "^0.2.4"
             },
             "engines": {
@@ -2827,9 +2666,9 @@
             "license": "MIT"
         },
         "node_modules/@types/estree": {
-            "version": "1.0.9",
-            "resolved": "https://registry.npmjs.org/@types/estree/-/estree-1.0.9.tgz",
-            "integrity": "sha512-GhdPgy1el4/ImP05X05Uw4cw2/M93BCUmnEvWZNStlCzEKME4Fkk+YpoA5OiHNQmoS7Cafb8Xa3Pya8m1Qrzeg==",
+            "version": "1.0.11",
+            "resolved": "https://registry.npmjs.org/@types/estree/-/estree-1.0.11.tgz",
+            "integrity": "sha512-YBdNe5JcjYR0sPhJW1QIeRCmI11YhYvaRuGCs9+WCeTTb+Yhb2BE2XMe5/wAqF10FK5g3+q1PDhQABfT7aX0gg==",
             "dev": true,
             "license": "MIT"
         },
@@ -2847,9 +2686,9 @@
             "license": "MIT"
         },
         "node_modules/@types/node": {
-            "version": "26.6.5",
-            "resolved": "https://registry.npmjs.org/@types/node/-/node-26.6.5.tgz",
-            "integrity": "sha512-uMzsv9stDdofIZBx4UGh4Z9ZgXnGC9seRDscilBcTHAeOFk67MZg/k9bWVfO+bk4qZmG+l52hRnLwUiH2LnJTg==",
+            "version": "26.6.11",
+            "resolved": "https://registry.npmjs.org/@types/node/-/node-26.6.11.tgz",
+            "integrity": "sha512-uUyQ2XLEz+EXh34lmS3GhKrkqn/8FU7KUiKRpk347At2bmnMVWss45yz8b4FG/tUtmV1tV/+TVkITItPROyeeQ==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -2857,9 +2696,9 @@
             }
         },
         "node_modules/@types/react": {
-            "version": "19.3.0",
-            "resolved": "https://registry.npmjs.org/@types/react/-/react-19.3.0.tgz",
-            "integrity": "sha512-N0rFCuH9YoxG9/m61l9MfpJKfmLOVU0em7ipIz6TRgSSkvReLB9vL85GB+yr8Bs5leqpvg96JSwF4ZS1s4viQg==",
+            "version": "19.3.3",
+            "resolved": "https://registry.npmjs.org/@types/react/-/react-19.3.3.tgz",
+            "integrity": "sha512-K8uWpJc4teiuOPdiP1umjeA9rGMgVPiXuoL66fcS1QlwBT1WMqY8PORmub9FadopIs+RCW6siYEs7Lpq+vDlog==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -3232,9 +3071,9 @@
             }
         },
         "node_modules/@vitejs/plugin-react": {
-            "version": "6.1.2",
-            "resolved": "https://registry.npmjs.org/@vitejs/plugin-react/-/plugin-react-6.1.2.tgz",
-            "integrity": "sha512-fhJNGUdscQa4HkI0xFxwonWyhnVReCPDbXI7FH7jmzpnVCrFQI7PRrhWecO263610vOrs9tr2Y4xcf8uAdFxbw==",
+            "version": "6.3.0",
+            "resolved": "https://registry.npmjs.org/@vitejs/plugin-react/-/plugin-react-6.3.0.tgz",
+            "integrity": "sha512-H9E955aVvD2F4zNHCw4eIZbIfF6xKldlh7MNu+hSU7xwQzh65lI/N+CJWqmfhi0PEjDXIt/H7T7J/4wU63KJiw==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -3244,9 +3083,9 @@
                 "node": "^20.19.0 || >=22.12.0"
             },
             "peerDependencies": {
-                "@rolldown/plugin-babel": "^0.1.7 || ^0.2.0",
+                "@rolldown/plugin-babel": "^0.1.7 || ^0.2.0 || ^0.3.0",
                 "babel-plugin-react-compiler": "^1.0.0",
-                "oxc-transform-react": "^0.152.0",
+                "oxc-transform-react": ">=0.152.0 <0.157.0",
                 "vite": "^8.0.0"
             },
             "peerDependenciesMeta": {
@@ -3262,16 +3101,16 @@
             }
         },
         "node_modules/@vitest/mocker": {
-            "version": "5.0.5",
-            "resolved": "https://registry.npmjs.org/@vitest/mocker/-/mocker-5.0.5.tgz",
-            "integrity": "sha512-xLL3lkDegJZw+MGoGaCCsFayDZthGgpAtr3Vziyfc4p7xH89K7KRPcRBBh/kEYm0Aqkt5DtTmkYpBtRV/FrHZg==",
+            "version": "5.1.2",
+            "resolved": "https://registry.npmjs.org/@vitest/mocker/-/mocker-5.1.2.tgz",
+            "integrity": "sha512-UGc97wUIy0Ji2+9GxzHEJiOhiwkaukgE7VYcUNnjpX3sWnwQ8XogmNXX4WyOukxYgKb8Nh2XFa7KId0ZjpmVhQ==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
                 "@jridgewell/trace-mapping": "0.3.31",
-                "@vitest/spy": "5.0.5",
+                "@vitest/spy": "5.1.2",
                 "estree-walker": "^3.0.3",
-                "magic-string": "^1.4.3"
+                "magic-string": "^1.4.5"
             },
             "funding": {
                 "url": "https://opencollective.com/vitest"
@@ -3289,20 +3128,10 @@
                 }
             }
         },
-        "node_modules/@vitest/mocker/node_modules/magic-string": {
-            "version": "1.4.4",
-            "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-1.4.4.tgz",
-            "integrity": "sha512-jQz9sVhrZuphH4NrAIHSgkDJCluQO7Ioi4KGRLa7aTUjAODQ13hENX0YIytqYE/rIkO485gQG2LeBxJaW53kkQ==",
-            "dev": true,
-            "license": "MIT",
-            "dependencies": {
-                "@jridgewell/sourcemap-codec": "^1.6.0"
-            }
-        },
         "node_modules/@vitest/spy": {
-            "version": "5.0.5",
-            "resolved": "https://registry.npmjs.org/@vitest/spy/-/spy-5.0.5.tgz",
-            "integrity": "sha512-lwJRExuH417257Q5wv9QYugN9IMJkoxcrKrYxGPQkBzl7wlNpTUxD/5yNX4ESKVUIShKPgkGchYPFMWOOk0wzw==",
+            "version": "5.1.2",
+            "resolved": "https://registry.npmjs.org/@vitest/spy/-/spy-5.1.2.tgz",
+            "integrity": "sha512-PQl0/3+p9GaY71+MHywN6oyHfLhVDD5kcbm7oNRldA2F0ExMU3S8RQdnpteJ9gFAdK5P6KCgE6LqCpUgy57KzA==",
             "dev": true,
             "license": "MIT",
             "funding": {
@@ -3419,9 +3248,9 @@
             }
         },
         "node_modules/autoprefixer": {
-            "version": "10.6.2",
-            "resolved": "https://registry.npmjs.org/autoprefixer/-/autoprefixer-10.6.2.tgz",
-            "integrity": "sha512-VOw9/yGTGwPPgzFcODtcv6zhEPIeIWkRSe10L2ri2f5vZ7ID7lCt6jZzRF5/ubgOZ+szYydmEF5AYsA5jxX1tA==",
+            "version": "10.7.1",
+            "resolved": "https://registry.npmjs.org/autoprefixer/-/autoprefixer-10.7.1.tgz",
+            "integrity": "sha512-31gytPEDUG/d6BMWYKP32EyyLmA0fxcR1sRuLsaOXrxq4qNVFcRLx9SUuWRqqoNzpynlxcyDHvCuOMjnWNJ9mQ==",
             "dev": true,
             "funding": [
                 {
@@ -3439,8 +3268,8 @@
             ],
             "license": "MIT",
             "dependencies": {
-                "browserslist": "^4.28.9",
-                "caniuse-lite": "^1.0.30001810",
+                "browserslist": "^4.29.6",
+                "caniuse-lite": "^1.0.30001828",
                 "fraction.js": "^5.3.4",
                 "picocolors": "^1.1.1",
                 "postcss-value-parser": "^4.2.0"
@@ -3456,15 +3285,18 @@
             }
         },
         "node_modules/balanced-match": {
-            "version": "1.0.2",
-            "resolved": "https://registry.npmjs.org/balanced-match/-/balanced-match-1.0.2.tgz",
-            "integrity": "sha512-3oSeUO0TMV67hN1AmbXsK4yaqU7tjiHlbxRDZOpH0KW9+CeX4bRAaX0Anxt0tx2MrpRpWwQaPwIlISEJhYU5Pw==",
-            "license": "MIT"
+            "version": "4.0.4",
+            "resolved": "https://registry.npmjs.org/balanced-match/-/balanced-match-4.0.4.tgz",
+            "integrity": "sha512-BLrgEcRTwX2o6gGxGOCNyMvGSp35YofuYzw9h1IMTRmKqttAZZVU67bdb9Pr2vUHA8+j3i2tJfjO6C6+4myGTA==",
+            "license": "MIT",
+            "engines": {
+                "node": "18 || 20 || >=22"
+            }
         },
         "node_modules/baseline-browser-mapping": {
-            "version": "2.11.33",
-            "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.33.tgz",
-            "integrity": "sha512-yiVKDX+qCMRKBE084lXvq9EcwFUhKZ2nU8TK1EQQuOgPNR/lmbGxXOeDdlGUqC2Zz11Cs9rk1d/8NfgBmlkt0w==",
+            "version": "2.11.40",
+            "resolved": "https://registry.npmjs.org/baseline-browser-mapping/-/baseline-browser-mapping-2.11.40.tgz",
+            "integrity": "sha512-WJhaQ3kW5+5BpOduI64ewvykhCyK/IHHG5jCIzivmW2nkYPRowUjs0DbBXY4CAr1LLrN7QEzZGL9727aXH9sJA==",
             "dev": true,
             "license": "Apache-2.0",
             "bin": {
@@ -3474,29 +3306,49 @@
                 "node": ">=6.0.0"
             }
         },
-        "node_modules/bidi-js": {
-            "version": "1.1.0",
-            "resolved": "https://registry.npmjs.org/bidi-js/-/bidi-js-1.1.0.tgz",
-            "integrity": "sha512-fX1Onk0tdVPC7obPWB5EbJ1z7NVhLq4m2xZLq2YXBkxzMXIGRpNMU88n0EPgWseKl12J7zXs7qrDxPK4sRs2fg==",
+        "node_modules/bcp-47": {
+            "version": "2.1.2",
+            "resolved": "https://registry.npmjs.org/bcp-47/-/bcp-47-2.1.2.tgz",
+            "integrity": "sha512-wsv86UuNFuPnVieKLyECTT+CP1WSAHeoIg5P3xu2kA9Z+7fVPoKt7dxzSeEhtJel0AI+NW3fIW3KtTKQKUCngg==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "require-from-string": "^2.0.2"
+                "is-alphabetical": "^2.0.0",
+                "is-alphanumerical": "^2.0.0",
+                "is-decimal": "^2.0.0"
+            },
+            "funding": {
+                "type": "github",
+                "url": "https://github.com/sponsors/wooorm"
+            }
+        },
+        "node_modules/bcp-47-match": {
+            "version": "2.0.3",
+            "resolved": "https://registry.npmjs.org/bcp-47-match/-/bcp-47-match-2.0.3.tgz",
+            "integrity": "sha512-JtTezzbAibu8G0R9op9zb3vcWZd9JF6M0xOYGPn0fNCd7wOpRB1mU2mH9T8gaBGbAAyIIVgB2G7xG0GP98zMAQ==",
+            "dev": true,
+            "license": "MIT",
+            "funding": {
+                "type": "github",
+                "url": "https://github.com/sponsors/wooorm"
             }
         },
         "node_modules/brace-expansion": {
-            "version": "2.1.7",
-            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-2.1.7.tgz",
-            "integrity": "sha512-uZbew1NqdmPDTMJ8ah1y+b+9QEJrfkXFk3RcTQw3X0jW/xRUvFKsg1CfQdSYGdTbXZWExtU3J3ccxtnfw1Fi0g==",
+            "version": "5.1.0",
+            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.0.tgz",
+            "integrity": "sha512-aa11Dv491GKnYqxaul3aRJ0szew7yMJMfZPnqD44NjGrZXoj62l41OEDDpdpC4eE2P88vBFfLuSyRhpG91NUvg==",
             "license": "MIT",
             "dependencies": {
-                "balanced-match": "^1.0.0"
+                "balanced-match": "^4.0.2"
+            },
+            "engines": {
+                "node": "20 || >=22"
             }
         },
         "node_modules/browserslist": {
-            "version": "4.29.5",
-            "resolved": "https://registry.npmjs.org/browserslist/-/browserslist-4.29.5.tgz",
-            "integrity": "sha512-khTmKu5NGYTotqcYo8Bew2k4RAE9PuXRSFRXG2lQBrCEQHyeQ/vX6gKMxfokwywBsLiXZMnHsmWMG1pnO8J7uQ==",
+            "version": "4.29.6",
+            "resolved": "https://registry.npmjs.org/browserslist/-/browserslist-4.29.6.tgz",
+            "integrity": "sha512-CmVVIQ3RVc5HxYEc9X84GvxK/C8C1wH8TlKAiO7uTxF8PDwt7r8t9Qk3J9NkMOVzX5O/HbLv3yzxZg9HPrnI9w==",
             "dev": true,
             "funding": [
                 {
@@ -3514,11 +3366,11 @@
             ],
             "license": "MIT",
             "dependencies": {
-                "baseline-browser-mapping": "^2.11.33",
-                "caniuse-lite": "^1.0.30001819",
-                "electron-to-chromium": "^1.5.464",
-                "node-releases": "^2.0.60",
-                "update-browserslist-db": "^1.3.4"
+                "baseline-browser-mapping": "^2.11.37",
+                "caniuse-lite": "^1.0.30001826",
+                "electron-to-chromium": "^1.5.486",
+                "node-releases": "^2.0.64",
+                "update-browserslist-db": "^1.4.0"
             },
             "bin": {
                 "browserslist": "cli.js"
@@ -3564,9 +3416,9 @@
             "license": "MIT"
         },
         "node_modules/caniuse-lite": {
-            "version": "1.0.30001819",
-            "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001819.tgz",
-            "integrity": "sha512-LFUqIIAwpzsIuevnKnsR9qnStBcgzPShTX61lBwN9uFkkf8o8zLiebEjbW8AYtZiF+1YKDWfdt/pWDtMuG8Xwg==",
+            "version": "1.0.30001829",
+            "resolved": "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001829.tgz",
+            "integrity": "sha512-FeVvlaVr3r+cdHIYXyZhtVkqroSYjYaoNxItxQNjusurUE+IqODawDsbzk02HJgi2RdKiaGGFm+EKbXku+yITg==",
             "dev": true,
             "funding": [
                 {
@@ -3725,24 +3577,10 @@
             "integrity": "sha512-gklSft7IuhriZKHKpuoA1fpJSLPNgvUMWMo5BlnzAJm0zNKnznoSv23IjtNqclx8eKi6ZcdvFFzYEER/+U1LoQ==",
             "license": "MIT"
         },
-        "node_modules/css-tree": {
-            "version": "3.2.1",
-            "resolved": "https://registry.npmjs.org/css-tree/-/css-tree-3.2.1.tgz",
-            "integrity": "sha512-X7sjQzceUhu1u7Y/ylrRZFU2FS6LRiFVp6rKLPg23y3x3c3DOKAwuXGDp+PAGjh6CSnCjYeAul8pcT8bAl+lSA==",
-            "dev": true,
-            "license": "MIT",
-            "dependencies": {
-                "mdn-data": "2.27.1",
-                "source-map-js": "^1.2.1"
-            },
-            "engines": {
-                "node": "^10 || ^12.20.0 || ^14.13.0 || >=15.0.0"
-            }
-        },
         "node_modules/csstype": {
-            "version": "3.2.3",
-            "resolved": "https://registry.npmjs.org/csstype/-/csstype-3.2.3.tgz",
-            "integrity": "sha512-z1HGKcYy2xA8AGQfwrn0PAy+PB7X/GSj3UVJW9qKyn43xWa+gl5nXmU4qqLMRzWVLFC8KusUX8T/0kCiOYpAIQ==",
+            "version": "3.2.4",
+            "resolved": "https://registry.npmjs.org/csstype/-/csstype-3.2.4.tgz",
+            "integrity": "sha512-PoKaoPzQapnEoqUSnHx1u6W6ku8CVEgKsnpmmzU3m1nwkidpPBQ8V/Zq2+bWNrsOKoKLwTGdbx6xF7BXP1zLVQ==",
             "dev": true,
             "license": "MIT"
         },
@@ -3847,9 +3685,9 @@
             "license": "MIT"
         },
         "node_modules/dompurify": {
-            "version": "3.4.17",
-            "resolved": "https://registry.npmjs.org/dompurify/-/dompurify-3.4.17.tgz",
-            "integrity": "sha512-B/pSlYVHQ58kqISD/yDjuJ1yfzI34m1gF4lAod2bwSRhiN4K5Cl3H8Af7hqB2PmTL911tdEudnnXn5FnhRoz0w==",
+            "version": "3.5.0",
+            "resolved": "https://registry.npmjs.org/dompurify/-/dompurify-3.5.0.tgz",
+            "integrity": "sha512-LYC0ZkE8P1V42JsRYTwMdme/2ET8SpOc5AA2eOFjP/IadvRd2fwiT4TVz5vkfy0XUx12aS2UaRkTnfVPNOv9vw==",
             "dev": true,
             "license": "(MPL-2.0 OR Apache-2.0)",
             "optionalDependencies": {
@@ -3870,9 +3708,9 @@
             }
         },
         "node_modules/electron-to-chromium": {
-            "version": "1.5.465",
-            "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.465.tgz",
-            "integrity": "sha512-zg4iUpbeGw7YNZsswc2xKr2uiBex2d8dELAXo92Icw3but1ULbrvK8USe6wVLaWjgJnKBARv0pchx9Owktx6wQ==",
+            "version": "1.5.495",
+            "resolved": "https://registry.npmjs.org/electron-to-chromium/-/electron-to-chromium-1.5.495.tgz",
+            "integrity": "sha512-dZcmtNbDI5oeT9uP9Z+D7h/H5C1mvBewDTLgZgo9WgyPmqOXSt2cmoCK99evPygUOn9lyXZ4w0Eb8APrkBjqBA==",
             "dev": true,
             "license": "ISC"
         },
@@ -3884,9 +3722,9 @@
             "license": "MIT"
         },
         "node_modules/enhanced-resolve": {
-            "version": "5.26.0",
-            "resolved": "https://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-5.26.0.tgz",
-            "integrity": "sha512-9vhedylFonb2YGogzUKX6+Ja72gOJbN1QHAqdrvqLwhdl/QWbKopzoUC9EbQNVsAns/bx/4uyqalrQAoy1IByw==",
+            "version": "5.27.0",
+            "resolved": "https://registry.npmjs.org/enhanced-resolve/-/enhanced-resolve-5.27.0.tgz",
+            "integrity": "sha512-Do6BB2xzlcc/odFg+XEYyneAx4T/WfywO71yw9ePS2tVfRsf7JVR4mUeELadIeHzixkzbG5DpluiEFPi2WGfYQ==",
             "license": "MIT",
             "dependencies": {
                 "graceful-fs": "^4.2.4",
@@ -3897,9 +3735,9 @@
             }
         },
         "node_modules/entities": {
-            "version": "8.1.0",
-            "resolved": "https://registry.npmjs.org/entities/-/entities-8.1.0.tgz",
-            "integrity": "sha512-kxL7msIffSuh9aaFAMD7rxAIuTRMAHMeBtgHW2yUdWw732ZNh4MehkF2gdjvtdmikkaIP9bFDDJOPlsvm7avrA==",
+            "version": "9.0.0",
+            "resolved": "https://registry.npmjs.org/entities/-/entities-9.0.0.tgz",
+            "integrity": "sha512-oJFNDJg3kTPwAD1cNn2+WmUq4wFoo09npc3Ydf1D7ED4smRiWrsKnaLxykrTWgyGEcusc87P5dxlAleol9kpkg==",
             "dev": true,
             "license": "BSD-2-Clause",
             "engines": {
@@ -3917,9 +3755,9 @@
             "license": "MIT"
         },
         "node_modules/es-toolkit": {
-            "version": "1.53.0",
-            "resolved": "https://registry.npmjs.org/es-toolkit/-/es-toolkit-1.53.0.tgz",
-            "integrity": "sha512-3+AYXp9fmJ/UhHBMYj2/U+RaUouMD90SzoItyDOB2Za7W6dB7fQApFGnZPl2MF6K8/Tv1koh1JyirSx/kju6Pw==",
+            "version": "1.53.2",
+            "resolved": "https://registry.npmjs.org/es-toolkit/-/es-toolkit-1.53.2.tgz",
+            "integrity": "sha512-iUqZ+NlwH4jUgRmXZUxFBsV/9762TQEa1O4IXLFBmDEjVHScBytKuseX23I0+v9ShZ5MYxEx6WKNzm6IPnex8g==",
             "dev": true,
             "license": "MIT",
             "workspaces": [
@@ -3980,9 +3818,9 @@
             }
         },
         "node_modules/exsolve": {
-            "version": "1.1.3",
-            "resolved": "https://registry.npmjs.org/exsolve/-/exsolve-1.1.3.tgz",
-            "integrity": "sha512-kuzL9zherLQoqDeQaS55AiiIg1kb4KYXaSusTtgZTPlvKP2gGCI82LNmBNh5RjDVUXIcmgx+/Mx7vPwRzBbhJA==",
+            "version": "1.2.0",
+            "resolved": "https://registry.npmjs.org/exsolve/-/exsolve-1.2.0.tgz",
+            "integrity": "sha512-h1pQPR9XoeSMdntRNCjyTznaume4UpfXrULBnlkZ2CUM/G5eSa+pBByGldO5uR8dxbPC+OuJXsPPNf+JZ81ADg==",
             "dev": true,
             "license": "MIT"
         },
@@ -4050,18 +3888,19 @@
             }
         },
         "node_modules/framer-motion": {
-            "version": "14.6.0",
-            "resolved": "https://registry.npmjs.org/framer-motion/-/framer-motion-14.6.0.tgz",
-            "integrity": "sha512-MzBgZxGgoHPfSLEXmo4o5XlZvb+nVRFdHtGjVhm6LMIEJKTt/8hNO023euL5mYyzc8llV/hQTfjnN68tNRHalw==",
+            "version": "14.14.0",
+            "resolved": "https://registry.npmjs.org/framer-motion/-/framer-motion-14.14.0.tgz",
+            "integrity": "sha512-fidRX0VzkZdA9OovFiBSzJtt9/jLcJpna78Z+KCqQQZIWoIpN3tOhEXAhhAw/FObUUh+o3Y18yx1F4BP0mVJ8Q==",
             "license": "MIT",
             "dependencies": {
-                "motion-dom": "14.6.0",
-                "motion-utils": "14.6.0",
+                "motion-dom": "14.14.0",
+                "motion-utils": "14.7.0",
                 "tslib": "^2.4.0"
             },
             "peerDependencies": {
                 "react": "^18.0.0 || ^19.0.0",
-                "react-dom": "^18.0.0 || ^19.0.0"
+                "react-dom": "^18.0.0 || ^19.0.0",
+                "remix": "^3.1.0"
             },
             "peerDependenciesMeta": {
                 "react": {
@@ -4069,6 +3908,9 @@
                 },
                 "react-dom": {
                     "optional": true
+                },
+                "remix": {
+                    "optional": true
                 }
             }
         },
@@ -4117,10 +3959,10 @@
             }
         },
         "node_modules/graceful-fs": {
-            "version": "4.2.11",
-            "resolved": "https://registry.npmjs.org/graceful-fs/-/graceful-fs-4.2.11.tgz",
-            "integrity": "sha512-RbJ5/jmFcNNCcDV5o9eTnBLJ/HszWV0P73bc+Ff4nS/rJj+YaS6IGyiOL0VoBYX+l1Wrl3k63h/KrH+nhJ0XvQ==",
-            "license": "ISC"
+            "version": "4.2.12",
+            "resolved": "https://registry.npmjs.org/graceful-fs/-/graceful-fs-4.2.12.tgz",
+            "integrity": "sha512-iuyGF2E4oafQfPsRrG2wtY2ILupMhvtdrhzrxB+0VcjsPpSPttpfYdjnGFGsTi5MaJFjI1jOKHPQ6UTbTj9TAw==",
+            "license": "BlueOak-1.0.0"
         },
         "node_modules/html-encoding-sniffer": {
             "version": "7.0.0",
@@ -4152,9 +3994,9 @@
             "license": "MIT"
         },
         "node_modules/i18next": {
-            "version": "26.5.11",
-            "resolved": "https://registry.npmjs.org/i18next/-/i18next-26.5.11.tgz",
-            "integrity": "sha512-Wc0klBPKxqZ2tL2qdAnF8xvvnWgr1IMGSY2ikTiAvaFVbz7xiFARtkoU4RidBDw1SyziGROp0qxu6qnJ7l2Wug==",
+            "version": "27.2.10",
+            "resolved": "https://registry.npmjs.org/i18next/-/i18next-27.2.10.tgz",
+            "integrity": "sha512-v2hQPOZ4yvfhK5CNyXevVjneTX85rDxgTKSV96tftmp89yrF1MEFIDV0i6jYKEnzR3lnWDe62HktDFy6624/UQ==",
             "funding": [
                 {
                     "type": "individual",
@@ -4170,6 +4012,9 @@
                 }
             ],
             "license": "MIT",
+            "engines": {
+                "node": ">=22"
+            },
             "peerDependencies": {
                 "typescript": "^5 || ^6 || ^7"
             },
@@ -4180,14 +4025,51 @@
             }
         },
         "node_modules/i18next-browser-languagedetector": {
-            "version": "8.2.3",
-            "resolved": "https://registry.npmjs.org/i18next-browser-languagedetector/-/i18next-browser-languagedetector-8.2.3.tgz",
-            "integrity": "sha512-0jSTK3ncpXj9MFdxRz+TVTKDkSvYH8ifB/OCmUdEMprvXC3vy7kEvdKpj0yYB72B0UKEHJLPMEeRVC/UXroWnw==",
+            "version": "8.3.1",
+            "resolved": "https://registry.npmjs.org/i18next-browser-languagedetector/-/i18next-browser-languagedetector-8.3.1.tgz",
+            "integrity": "sha512-W7dfKWlmaxuy5zsKsu8vKm7SQ0R6T1Tw7XRMKCh3bt98q9m5Q73GKF1PiqtvcwzC+AZvfUCugbfcIYQkDfHeAg==",
             "license": "MIT",
             "dependencies": {
                 "@babel/runtime": "^7.29.2"
             }
         },
+        "node_modules/is-alphabetical": {
+            "version": "2.0.1",
+            "resolved": "https://registry.npmjs.org/is-alphabetical/-/is-alphabetical-2.0.1.tgz",
+            "integrity": "sha512-FWyyY60MeTNyeSRpkM2Iry0G9hpr7/9kD40mD/cGQEuilcZYS4okz8SN2Q6rLCJ8gbCt6fN+rC+6tMGS99LaxQ==",
+            "dev": true,
+            "license": "MIT",
+            "funding": {
+                "type": "github",
+                "url": "https://github.com/sponsors/wooorm"
+            }
+        },
+        "node_modules/is-alphanumerical": {
+            "version": "2.0.1",
+            "resolved": "https://registry.npmjs.org/is-alphanumerical/-/is-alphanumerical-2.0.1.tgz",
+            "integrity": "sha512-hmbYhX/9MUMF5uh7tOXyK/n0ZvWpad5caBA17GsC6vyuCqaWliRG5K1qS9inmUhEMaOBIW7/whAnSwveW/LtZw==",
+            "dev": true,
+            "license": "MIT",
+            "dependencies": {
+                "is-alphabetical": "^2.0.0",
+                "is-decimal": "^2.0.0"
+            },
+            "funding": {
+                "type": "github",
+                "url": "https://github.com/sponsors/wooorm"
+            }
+        },
+        "node_modules/is-decimal": {
+            "version": "2.0.1",
+            "resolved": "https://registry.npmjs.org/is-decimal/-/is-decimal-2.0.1.tgz",
+            "integrity": "sha512-AAB9hiomQs5DXWcRB1rqsxGUstbRroFOPPVAomNk/3XHR5JyEZChOyTWe2oayKnsSsr/kcGqF+z6yuH6HHpN0A==",
+            "dev": true,
+            "license": "MIT",
+            "funding": {
+                "type": "github",
+                "url": "https://github.com/sponsors/wooorm"
+            }
+        },
         "node_modules/is-fullwidth-code-point": {
             "version": "3.0.0",
             "resolved": "https://registry.npmjs.org/is-fullwidth-code-point/-/is-fullwidth-code-point-3.0.0.tgz",
@@ -4259,41 +4141,39 @@
             }
         },
         "node_modules/jsdom": {
-            "version": "30.1.3",
-            "resolved": "https://registry.npmjs.org/jsdom/-/jsdom-30.1.3.tgz",
-            "integrity": "sha512-hQMUPvRgN7KxsfIytDQji7bimuJeRQa6Qo5+iuiZQk5CafeRxLIA10/cG5YCBFNpD9RO3oqIiN4CO1Y44kxqXg==",
+            "version": "31.0.1",
+            "resolved": "https://registry.npmjs.org/jsdom/-/jsdom-31.0.1.tgz",
+            "integrity": "sha512-CbhJL8ZQg3eKswxSZth4QO9tW0jPIhmR0vtSXQSbKSfWbwIT6hoRc17wdHIVTQ43KI0mdV5iTJr3281IDgVZ5g==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@asamuzakjp/css-color": "^7.1.3",
-                "@asamuzakjp/dom-selector": "^10.0.3",
-                "@bramus/specificity": "^2.4.2",
-                "@csstools/css-syntax-patches-for-csstree": "^1.1.15",
                 "@exodus/bytes": "^1.16.0",
-                "css-tree": "^3.2.1",
+                "bcp-47": "^2.1.2",
+                "bcp-47-match": "^2.0.3",
                 "data-urls": "^8.0.0",
                 "decimal.js": "^10.6.0",
                 "html-encoding-sniffer": "^7.0.0",
                 "is-potential-custom-element-name": "^1.0.1",
                 "lru-cache": "^11.5.3",
-                "parse5": "^8.0.1",
+                "parse5": "^8.1.0",
+                "parse5-parser-stream": "^8.1.0",
                 "saxes": "^6.0.0",
                 "tough-cookie": "^6.0.2",
-                "undici": "^8.12.1",
+                "undici": "^8.12.3",
                 "w3c-xmlserializer": "^6.0.0",
                 "webidl-conversions": "^8.0.1",
                 "whatwg-mimetype": "^5.0.0",
-                "whatwg-url": "^17.2.0",
+                "whatwg-url": "^17.3.0",
                 "xml-name-validator": "^5.0.0"
             },
             "engines": {
                 "node": "^22.22.2 || ^24.15.0 || >=26.0.0"
             },
             "peerDependencies": {
-                "canvas": "^3.2.3"
+                "@napi-rs/canvas": "^1.0.13"
             },
             "peerDependenciesMeta": {
-                "canvas": {
+                "@napi-rs/canvas": {
                     "optional": true
                 }
             }
@@ -4318,9 +4198,9 @@
             "license": "MIT"
         },
         "node_modules/lightningcss": {
-            "version": "1.32.0",
-            "resolved": "https://registry.npmjs.org/lightningcss/-/lightningcss-1.32.0.tgz",
-            "integrity": "sha512-NXYBzinNrblfraPGyrbPoD19C1h9lfI/1mzgWYvXUTe414Gz/X1FD2XBZSZM7rRTrMA8JL3OtAaGifrIKhQ5yQ==",
+            "version": "1.33.0",
+            "resolved": "https://registry.npmjs.org/lightningcss/-/lightningcss-1.33.0.tgz",
+            "integrity": "sha512-WkUDrojuJs0xkgGf2udWxa3yGBRxPtxUkB79i6aCZLRgc7PM8fZe9TosfPDcvEpQZbuFASnHYmRLBLUbmLOIIA==",
             "license": "MPL-2.0",
             "dependencies": {
                 "detect-libc": "^2.0.3"
@@ -4333,30 +4213,30 @@
                 "url": "https://opencollective.com/parcel"
             },
             "optionalDependencies": {
-                "lightningcss-android-arm64": "1.32.0",
-                "lightningcss-darwin-arm64": "1.32.0",
-                "lightningcss-darwin-x64": "1.32.0",
-                "lightningcss-freebsd-x64": "1.32.0",
-                "lightningcss-linux-arm-gnueabihf": "1.32.0",
-                "lightningcss-linux-arm64-gnu": "1.32.0",
-                "lightningcss-linux-arm64-musl": "1.32.0",
-                "lightningcss-linux-x64-gnu": "1.32.0",
-                "lightningcss-linux-x64-musl": "1.32.0",
-                "lightningcss-win32-arm64-msvc": "1.32.0",
-                "lightningcss-win32-x64-msvc": "1.32.0"
-            }
-        },
-        "node_modules/lightningcss-android-arm64": {
-            "version": "1.32.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-android-arm64/-/lightningcss-android-arm64-1.32.0.tgz",
-            "integrity": "sha512-YK7/ClTt4kAK0vo6w3X+Pnm0D2cf2vPHbhOXdoNti1Ga0al1P4TBZhwjATvjNwLEBCnKvjJc2jQgHXH0NEwlAg==",
-            "cpu": [
-                "arm64"
-            ],
-            "license": "MPL-2.0",
-            "optional": true,
-            "os": [
-                "android"
+                "lightningcss-android-arm64": "1.33.0",
+                "lightningcss-darwin-arm64": "1.33.0",
+                "lightningcss-darwin-x64": "1.33.0",
+                "lightningcss-freebsd-x64": "1.33.0",
+                "lightningcss-linux-arm-gnueabihf": "1.33.0",
+                "lightningcss-linux-arm64-gnu": "1.33.0",
+                "lightningcss-linux-arm64-musl": "1.33.0",
+                "lightningcss-linux-x64-gnu": "1.33.0",
+                "lightningcss-linux-x64-musl": "1.33.0",
+                "lightningcss-win32-arm64-msvc": "1.33.0",
+                "lightningcss-win32-x64-msvc": "1.33.0"
+            }
+        },
+        "node_modules/lightningcss-android-arm64": {
+            "version": "1.33.0",
+            "resolved": "https://registry.npmjs.org/lightningcss-android-arm64/-/lightningcss-android-arm64-1.33.0.tgz",
+            "integrity": "sha512-gEpRTalKdosp4Bb8qWtc2iOgE5SeIHlpS1up9bFq2wAyYhl1UdTObYiHe98zEM9SQvSoqQZ1IQD0JNpg3Ml5pg==",
+            "cpu": [
+                "arm64"
+            ],
+            "license": "MPL-2.0",
+            "optional": true,
+            "os": [
+                "android"
             ],
             "engines": {
                 "node": ">= 12.0.0"
@@ -4367,9 +4247,9 @@
             }
         },
         "node_modules/lightningcss-darwin-arm64": {
-            "version": "1.32.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-darwin-arm64/-/lightningcss-darwin-arm64-1.32.0.tgz",
-            "integrity": "sha512-RzeG9Ju5bag2Bv1/lwlVJvBE3q6TtXskdZLLCyfg5pt+HLz9BqlICO7LZM7VHNTTn/5PRhHFBSjk5lc4cmscPQ==",
+            "version": "1.33.0",
+            "resolved": "https://registry.npmjs.org/lightningcss-darwin-arm64/-/lightningcss-darwin-arm64-1.33.0.tgz",
+            "integrity": "sha512-Sciaz8eenNTKn9b3t7+xr0ipTp9YxKQY4npwQ3mrRuL0BAVHBLyZxofhaKBAVtzmtRZ/zTyo0/to4B1uWG/Djg==",
             "cpu": [
                 "arm64"
             ],
@@ -4387,9 +4267,9 @@
             }
         },
         "node_modules/lightningcss-darwin-x64": {
-            "version": "1.32.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-darwin-x64/-/lightningcss-darwin-x64-1.32.0.tgz",
-            "integrity": "sha512-U+QsBp2m/s2wqpUYT/6wnlagdZbtZdndSmut/NJqlCcMLTWp5muCrID+K5UJ6jqD2BFshejCYXniPDbNh73V8w==",
+            "version": "1.33.0",
+            "resolved": "https://registry.npmjs.org/lightningcss-darwin-x64/-/lightningcss-darwin-x64-1.33.0.tgz",
+            "integrity": "sha512-Z5UPAxzrjlWNNyGy6i65cJzzvgJ5D3T6wMvs+gWpY9d7qRhANrxqAp6LhxIgZhWEw18RfJTGcRxjuLIBr+m8XQ==",
             "cpu": [
                 "x64"
             ],
@@ -4407,9 +4287,9 @@
             }
         },
         "node_modules/lightningcss-freebsd-x64": {
-            "version": "1.32.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-freebsd-x64/-/lightningcss-freebsd-x64-1.32.0.tgz",
-            "integrity": "sha512-JCTigedEksZk3tHTTthnMdVfGf61Fky8Ji2E4YjUTEQX14xiy/lTzXnu1vwiZe3bYe0q+SpsSH/CTeDXK6WHig==",
+            "version": "1.33.0",
+            "resolved": "https://registry.npmjs.org/lightningcss-freebsd-x64/-/lightningcss-freebsd-x64-1.33.0.tgz",
+            "integrity": "sha512-QQM/Ti/hQajJwCY+RiWuCZ9sdtI/XQk7nDK5vC8kkdwixezOlDgvDx7+RT+QjK6FcFT4MpsuoBnHIo/O3StRRg==",
             "cpu": [
                 "x64"
             ],
@@ -4427,9 +4307,9 @@
             }
         },
         "node_modules/lightningcss-linux-arm-gnueabihf": {
-            "version": "1.32.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-linux-arm-gnueabihf/-/lightningcss-linux-arm-gnueabihf-1.32.0.tgz",
-            "integrity": "sha512-x6rnnpRa2GL0zQOkt6rts3YDPzduLpWvwAF6EMhXFVZXD4tPrBkEFqzGowzCsIWsPjqSK+tyNEODUBXeeVHSkw==",
+            "version": "1.33.0",
+            "resolved": "https://registry.npmjs.org/lightningcss-linux-arm-gnueabihf/-/lightningcss-linux-arm-gnueabihf-1.33.0.tgz",
+            "integrity": "sha512-N7FVBe6iS24MlM6R/4RBTxGhQheZGs7tiQ9U32UtF75NzP5Q7xWPRqLBCKxlRQRk3rY1jCIPLzx7WzOhuUIRLQ==",
             "cpu": [
                 "arm"
             ],
@@ -4447,9 +4327,9 @@
             }
         },
         "node_modules/lightningcss-linux-arm64-gnu": {
-            "version": "1.32.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-linux-arm64-gnu/-/lightningcss-linux-arm64-gnu-1.32.0.tgz",
-            "integrity": "sha512-0nnMyoyOLRJXfbMOilaSRcLH3Jw5z9HDNGfT/gwCPgaDjnx0i8w7vBzFLFR1f6CMLKF8gVbebmkUN3fa/kQJpQ==",
+            "version": "1.33.0",
+            "resolved": "https://registry.npmjs.org/lightningcss-linux-arm64-gnu/-/lightningcss-linux-arm64-gnu-1.33.0.tgz",
+            "integrity": "sha512-j2v/itmy4HlNxlc6voKXYgBqNi0Ng2LShg4z7GufpEgs05P+2suBVyi9I6YHq5uoVFx9ETin3eCEhLVyXGQnKg==",
             "cpu": [
                 "arm64"
             ],
@@ -4470,9 +4350,9 @@
             }
         },
         "node_modules/lightningcss-linux-arm64-musl": {
-            "version": "1.32.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-linux-arm64-musl/-/lightningcss-linux-arm64-musl-1.32.0.tgz",
-            "integrity": "sha512-UpQkoenr4UJEzgVIYpI80lDFvRmPVg6oqboNHfoH4CQIfNA+HOrZ7Mo7KZP02dC6LjghPQJeBsvXhJod/wnIBg==",
+            "version": "1.33.0",
+            "resolved": "https://registry.npmjs.org/lightningcss-linux-arm64-musl/-/lightningcss-linux-arm64-musl-1.33.0.tgz",
+            "integrity": "sha512-yiO5ROMuYQgXbC60yjZU5CYSFZGKXL0HFATXt9mHJn1+zW55oCtMI9NfcVhYLMFDL7gV7oBPon/EmMMGg2OvtQ==",
             "cpu": [
                 "arm64"
             ],
@@ -4493,9 +4373,9 @@
             }
         },
         "node_modules/lightningcss-linux-x64-gnu": {
-            "version": "1.32.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-linux-x64-gnu/-/lightningcss-linux-x64-gnu-1.32.0.tgz",
-            "integrity": "sha512-V7Qr52IhZmdKPVr+Vtw8o+WLsQJYCTd8loIfpDaMRWGUZfBOYEJeyJIkqGIDMZPwPx24pUMfwSxxI8phr/MbOA==",
+            "version": "1.33.0",
+            "resolved": "https://registry.npmjs.org/lightningcss-linux-x64-gnu/-/lightningcss-linux-x64-gnu-1.33.0.tgz",
+            "integrity": "sha512-ar+Ju7LmcN0Jo4FpL4hpFybwNG9/3A/Br5KW2n2jyODg3MEZXaDYADdemoNS+BDNfMgKvylJLj4S5tyRActuAg==",
             "cpu": [
                 "x64"
             ],
@@ -4516,9 +4396,9 @@
             }
         },
         "node_modules/lightningcss-linux-x64-musl": {
-            "version": "1.32.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-linux-x64-musl/-/lightningcss-linux-x64-musl-1.32.0.tgz",
-            "integrity": "sha512-bYcLp+Vb0awsiXg/80uCRezCYHNg1/l3mt0gzHnWV9XP1W5sKa5/TCdGWaR/zBM2PeF/HbsQv/j2URNOiVuxWg==",
+            "version": "1.33.0",
+            "resolved": "https://registry.npmjs.org/lightningcss-linux-x64-musl/-/lightningcss-linux-x64-musl-1.33.0.tgz",
+            "integrity": "sha512-RYiYbkokw0trfKqqzfF55lginwEPrD3OJDfTuJzFs1MK6iFnDenaz1fqLLtX4ITG3OktJQXOeTaw1awrBAlZPw==",
             "cpu": [
                 "x64"
             ],
@@ -4539,9 +4419,9 @@
             }
         },
         "node_modules/lightningcss-win32-arm64-msvc": {
-            "version": "1.32.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-win32-arm64-msvc/-/lightningcss-win32-arm64-msvc-1.32.0.tgz",
-            "integrity": "sha512-8SbC8BR40pS6baCM8sbtYDSwEVQd4JlFTOlaD3gWGHfThTcABnNDBda6eTZeqbofalIJhFx0qKzgHJmcPTnGdw==",
+            "version": "1.33.0",
+            "resolved": "https://registry.npmjs.org/lightningcss-win32-arm64-msvc/-/lightningcss-win32-arm64-msvc-1.33.0.tgz",
+            "integrity": "sha512-1K+MPfLSFVpphzpdbfkhlWk6wBrTObBzS2T6db10PNOZgR9GoVsAWzwNyuhUYYbTp23j+4RrncfujZ4uAzXvwA==",
             "cpu": [
                 "arm64"
             ],
@@ -4559,9 +4439,9 @@
             }
         },
         "node_modules/lightningcss-win32-x64-msvc": {
-            "version": "1.32.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-win32-x64-msvc/-/lightningcss-win32-x64-msvc-1.32.0.tgz",
-            "integrity": "sha512-Amq9B/SoZYdDi1kFrojnoqPLxYhQ4Wo5XiL8EVJrVsB8ARoC1PWW6VGtT0WKCemjy8aC+louJnjS7U18x3b06Q==",
+            "version": "1.33.0",
+            "resolved": "https://registry.npmjs.org/lightningcss-win32-x64-msvc/-/lightningcss-win32-x64-msvc-1.33.0.tgz",
+            "integrity": "sha512-OlEICDx/Xl0FqSp4bry8zFnCvGpig3Gl4gCquvYwHuqJKEC1+n9NgDniFvqHGmMv1ZkqDJrDqKKSykTDX+ehuA==",
             "cpu": [
                 "x64"
             ],
@@ -4595,9 +4475,9 @@
             }
         },
         "node_modules/lucide-react": {
-            "version": "1.61.0",
-            "resolved": "https://registry.npmjs.org/lucide-react/-/lucide-react-1.61.0.tgz",
-            "integrity": "sha512-v2SQPPPNjnr+BlhL9Spuzmo5yR+hLkftfuE4E3jaxdNPgSH0hJKPcLJBP7yAta87jQNPsSERS59PJjCJ/CorBA==",
+            "version": "1.83.0",
+            "resolved": "https://registry.npmjs.org/lucide-react/-/lucide-react-1.83.0.tgz",
+            "integrity": "sha512-bYosQeQphbbNtdWT4DvY1/wlen2CcsZEQI/pMykcQ8twiu+T7m7cY7s8hOTJiMEAs3nUxCkeCxTe4ohczS5jhA==",
             "license": "ISC",
             "peerDependencies": {
                 "@types/react": "*",
@@ -4629,49 +4509,43 @@
             }
         },
         "node_modules/magic-string": {
-            "version": "0.30.21",
-            "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-0.30.21.tgz",
-            "integrity": "sha512-vd2F4YUyEXKGcLHoq+TEyCjxueSeHnFxyyjNp80yg0XV4vUhnDer/lvvlqM/arB5bXQN5K2/3oinyCRyx8T2CQ==",
+            "version": "1.4.5",
+            "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-1.4.5.tgz",
+            "integrity": "sha512-oLLC2+YvQUfAa+vxoufE/yc1icb87M9iXIRqAoR/2EhE/8cb3SF/+Gi0c2By1B+5Vz2e2vQtUvHiu1+63Znh+w==",
             "license": "MIT",
             "dependencies": {
-                "@jridgewell/sourcemap-codec": "^1.5.5"
+                "@jridgewell/sourcemap-codec": "^1.6.0"
             }
         },
-        "node_modules/mdn-data": {
-            "version": "2.27.1",
-            "resolved": "https://registry.npmjs.org/mdn-data/-/mdn-data-2.27.1.tgz",
-            "integrity": "sha512-9Yubnt3e8A0OKwxYSXyhLymGW4sCufcLG6VdiDdUGVkPhpqLxlvP5vl1983gQjJl3tqbrM731mjaZaP68AgosQ==",
-            "dev": true,
-            "license": "CC0-1.0"
-        },
         "node_modules/minimatch": {
-            "version": "9.0.9",
-            "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-9.0.9.tgz",
-            "integrity": "sha512-OBwBN9AL4dqmETlpS2zasx+vTeWclWzkblfZk7KTA5j3jeOONz/tRCnZomUyvNg83wL5Zv9Ss6HMJXAgL8R2Yg==",
-            "license": "ISC",
+            "version": "11.0.9",
+            "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.9.tgz",
+            "integrity": "sha512-KCFkfyjqerNlSstjlhIGNXIKZGA/6O4V4RlhZ+Dsr621SPPw0mzlypE9D9ZOoPiVefHID+j7/XuMMlqfD/F60Q==",
+            "license": "BlueOak-1.0.0",
             "dependencies": {
-                "brace-expansion": "^2.0.2"
+                "@isaacs/nonrecursive-glob-match": "^1.1.0",
+                "brace-expansion": "^5.0.12"
             },
             "engines": {
-                "node": ">=16 || 14 >=14.17"
+                "node": "20 || >=22"
             },
             "funding": {
                 "url": "https://github.com/sponsors/isaacs"
             }
         },
         "node_modules/motion-dom": {
-            "version": "14.6.0",
-            "resolved": "https://registry.npmjs.org/motion-dom/-/motion-dom-14.6.0.tgz",
-            "integrity": "sha512-lIojTl9aYSPIkeOOSzBliy1nNvpdO3JtVzW2WgTXQlOP4ZMuJhtWO3fP7OD4TVFwlRucdvxlDSMkL+fEQnQ52A==",
+            "version": "14.14.0",
+            "resolved": "https://registry.npmjs.org/motion-dom/-/motion-dom-14.14.0.tgz",
+            "integrity": "sha512-IAxcKhYkuQA2W0Tlx1AvVgImfqEoF3/t3IovbPQJlYkefmGsmrXjn967lMII5VmFmLpQEab4+ZkHo/ijJ4Esig==",
             "license": "MIT",
             "dependencies": {
-                "motion-utils": "14.6.0"
+                "motion-utils": "14.7.0"
             }
         },
         "node_modules/motion-utils": {
-            "version": "14.6.0",
-            "resolved": "https://registry.npmjs.org/motion-utils/-/motion-utils-14.6.0.tgz",
-            "integrity": "sha512-bZJo2AmQ2aOFkaato6VXrTbkPG0XhMzivWUWSaI59pxyllj8QMQUFZ84MYRQnPkK+7dr4KldyJwF2+RM0sdq/w==",
+            "version": "14.7.0",
+            "resolved": "https://registry.npmjs.org/motion-utils/-/motion-utils-14.7.0.tgz",
+            "integrity": "sha512-woO0/Nb7ys75f94fjvQi/6leiHGvZUYkeHUPEZ3vxsV+9OpEVhkxp01x8MlRwX0zt31EqgXsKDAoBoJLC148Tw==",
             "license": "MIT"
         },
         "node_modules/ms": {
@@ -4698,6 +4572,24 @@
                 "node": "^10 || ^12 || ^13.7 || ^14 || >=15.0.1"
             }
         },
+        "node_modules/napi-windows-process-start-time": {
+            "version": "0.1.0",
+            "resolved": "https://registry.npmjs.org/napi-windows-process-start-time/-/napi-windows-process-start-time-0.1.0.tgz",
+            "integrity": "sha512-zHxhzKsIFu3elch3eFw69WEUGc79DFhbc3nD/WEOzWL/pFFLZRW13EHnuO0c+0YjncE5uCaS9ICHxOBXkb6vPw==",
+            "cpu": [
+                "x64",
+                "arm64"
+            ],
+            "dev": true,
+            "license": "MIT",
+            "optional": true,
+            "os": [
+                "win32"
+            ],
+            "engines": {
+                "node": ">=20"
+            }
+        },
         "node_modules/next-themes": {
             "version": "0.4.6",
             "resolved": "https://registry.npmjs.org/next-themes/-/next-themes-0.4.6.tgz",
@@ -4778,9 +4670,9 @@
             }
         },
         "node_modules/node-releases": {
-            "version": "2.0.60",
-            "resolved": "https://registry.npmjs.org/node-releases/-/node-releases-2.0.60.tgz",
-            "integrity": "sha512-OmO8+GM1JUZqXET720VrJCwkjUCXmCMQm0Z3UDDRbfNLHS4NEAvY60j5jiFv0tkKw2PNNlqOLhahVmwJIOLDIQ==",
+            "version": "2.0.66",
+            "resolved": "https://registry.npmjs.org/node-releases/-/node-releases-2.0.66.tgz",
+            "integrity": "sha512-uSMWN9/XtWzxaE0d9ZNHe00Hda6028AXH3WRjTsK71neiPCSeL5nGSD9MXTQX/6Qx0k7Op1AyyinmIUw9fBzrg==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -4921,9 +4813,9 @@
             "license": "MIT"
         },
         "node_modules/oxlint": {
-            "version": "1.89.0",
-            "resolved": "https://registry.npmjs.org/oxlint/-/oxlint-1.89.0.tgz",
-            "integrity": "sha512-a25hkfo61okGPvJz432fRIPoxlKtNnOVy9w4rzrmGgNm4iVTPwpSQlmdqNWnp6p9QyyPVfAZRgnf5XvSBZFk/A==",
+            "version": "1.95.0",
+            "resolved": "https://registry.npmjs.org/oxlint/-/oxlint-1.95.0.tgz",
+            "integrity": "sha512-eNzjFjm1TU02/+ohAJjOB7aekRQgTXhOWxMGscEm8VJMokNnnix+PCZn7kqIuGIqxAoBnHxatqlN3Chz3N6PKA==",
             "dev": true,
             "license": "MIT",
             "bin": {
@@ -4936,28 +4828,28 @@
                 "url": "https://github.com/sponsors/oxc-project"
             },
             "optionalDependencies": {
-                "@oxlint/binding-android-arm-eabi": "1.89.0",
-                "@oxlint/binding-android-arm64": "1.89.0",
-                "@oxlint/binding-darwin-arm64": "1.89.0",
-                "@oxlint/binding-darwin-x64": "1.89.0",
-                "@oxlint/binding-freebsd-x64": "1.89.0",
-                "@oxlint/binding-linux-arm-gnueabihf": "1.89.0",
-                "@oxlint/binding-linux-arm-musleabihf": "1.89.0",
-                "@oxlint/binding-linux-arm64-gnu": "1.89.0",
-                "@oxlint/binding-linux-arm64-musl": "1.89.0",
-                "@oxlint/binding-linux-ppc64-gnu": "1.89.0",
-                "@oxlint/binding-linux-riscv64-gnu": "1.89.0",
-                "@oxlint/binding-linux-riscv64-musl": "1.89.0",
-                "@oxlint/binding-linux-s390x-gnu": "1.89.0",
-                "@oxlint/binding-linux-x64-gnu": "1.89.0",
-                "@oxlint/binding-linux-x64-musl": "1.89.0",
-                "@oxlint/binding-openharmony-arm64": "1.89.0",
-                "@oxlint/binding-win32-arm64-msvc": "1.89.0",
-                "@oxlint/binding-win32-ia32-msvc": "1.89.0",
-                "@oxlint/binding-win32-x64-msvc": "1.89.0"
+                "@oxlint/binding-android-arm-eabi": "1.95.0",
+                "@oxlint/binding-android-arm64": "1.95.0",
+                "@oxlint/binding-darwin-arm64": "1.95.0",
+                "@oxlint/binding-darwin-x64": "1.95.0",
+                "@oxlint/binding-freebsd-x64": "1.95.0",
+                "@oxlint/binding-linux-arm-gnueabihf": "1.95.0",
+                "@oxlint/binding-linux-arm-musleabihf": "1.95.0",
+                "@oxlint/binding-linux-arm64-gnu": "1.95.0",
+                "@oxlint/binding-linux-arm64-musl": "1.95.0",
+                "@oxlint/binding-linux-ppc64-gnu": "1.95.0",
+                "@oxlint/binding-linux-riscv64-gnu": "1.95.0",
+                "@oxlint/binding-linux-riscv64-musl": "1.95.0",
+                "@oxlint/binding-linux-s390x-gnu": "1.95.0",
+                "@oxlint/binding-linux-x64-gnu": "1.95.0",
+                "@oxlint/binding-linux-x64-musl": "1.95.0",
+                "@oxlint/binding-openharmony-arm64": "1.95.0",
+                "@oxlint/binding-win32-arm64-msvc": "1.95.0",
+                "@oxlint/binding-win32-ia32-msvc": "1.95.0",
+                "@oxlint/binding-win32-x64-msvc": "1.95.0"
             },
             "peerDependencies": {
-                "oxlint-tsgolint": ">=7.0.2003",
+                "oxlint-tsgolint": ">=7.0.2008",
                 "vite-plus": "*"
             },
             "peerDependenciesMeta": {
@@ -4985,13 +4877,26 @@
             "license": "MIT"
         },
         "node_modules/parse5": {
-            "version": "8.0.1",
-            "resolved": "https://registry.npmjs.org/parse5/-/parse5-8.0.1.tgz",
-            "integrity": "sha512-z1e/HMG90obSGeidlli3hj7cbocou0/wa5HacvI3ASx34PecNjNQeaHNo5WIZpWofN9kgkqV1q5YvXe3F0FoPw==",
+            "version": "8.1.1",
+            "resolved": "https://registry.npmjs.org/parse5/-/parse5-8.1.1.tgz",
+            "integrity": "sha512-EcR/6WDcU7b2N3vQSxKALCk9lXGtUMQxXio008OEMBE0kavu/7JLfBEeFPzi43nMqVDSbEn3QCK+BMCc9zO//w==",
+            "dev": true,
+            "license": "MIT",
+            "dependencies": {
+                "entities": "^9.0.0"
+            },
+            "funding": {
+                "url": "https://github.com/inikulin/parse5?sponsor=1"
+            }
+        },
+        "node_modules/parse5-parser-stream": {
+            "version": "8.1.1",
+            "resolved": "https://registry.npmjs.org/parse5-parser-stream/-/parse5-parser-stream-8.1.1.tgz",
+            "integrity": "sha512-hMcVbbUJcQmP8rURWUdYrT1flRiBiBVjq/RYGguJpDUgIXSqdYKlE0CxthmdMWoSlBAuL5bUBa73g0pttSy7Hw==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "entities": "^8.0.0"
+                "parse5": "^8.1.1"
             },
             "funding": {
                 "url": "https://github.com/inikulin/parse5?sponsor=1"
@@ -5043,20 +4948,20 @@
             }
         },
         "node_modules/pkg-types/node_modules/confbox": {
-            "version": "0.3.1",
-            "resolved": "https://registry.npmjs.org/confbox/-/confbox-0.3.1.tgz",
-            "integrity": "sha512-cKUSoKa8YxFZZSmraVi7onONx3amu77ngK3kGpsYHDH7drPwCRkQE1RYMPlLRrMtnciRj274XNRxcHxnKmDSnA==",
+            "version": "0.3.2",
+            "resolved": "https://registry.npmjs.org/confbox/-/confbox-0.3.2.tgz",
+            "integrity": "sha512-ZUAKhKlkCOrIGKc8cj7zek9s9z1mveHif/25nUshI2BzCRzF7KH7KHa+Lnh2ubq+e1tIlaFuP763mzW4qVoehg==",
             "dev": true,
             "license": "MIT"
         },
         "node_modules/playwright": {
-            "version": "1.64.1",
-            "resolved": "https://registry.npmjs.org/playwright/-/playwright-1.64.1.tgz",
-            "integrity": "sha512-HCrVhHr5QQuwYoswEUGTb7gGp522yflbv/ST8nF4sFWGuLjQCt17Q/EubpGGSNKYn1tsTCPZxqHhHCfVURu7UA==",
+            "version": "1.65.1",
+            "resolved": "https://registry.npmjs.org/playwright/-/playwright-1.65.1.tgz",
+            "integrity": "sha512-vJ1FuoOrNwOKHUIVEvSt3jT1L+wjjDpwhwIstKtfvTh8XIG4FG4bIFuvNdMxi81LGfAhUgUZleVFaOLY4RIUUw==",
             "dev": true,
             "license": "Apache-2.0",
             "dependencies": {
-                "playwright-core": "1.64.1"
+                "playwright-core": "1.65.1"
             },
             "bin": {
                 "playwright": "cli.js"
@@ -5066,9 +4971,9 @@
             }
         },
         "node_modules/playwright-core": {
-            "version": "1.64.1",
-            "resolved": "https://registry.npmjs.org/playwright-core/-/playwright-core-1.64.1.tgz",
-            "integrity": "sha512-BC4s8y6SEVA6Q1rSxZTto8hI1KUI3xXlHGZgvGqP4IqPdI/a6FX9H29IDNz7vKo9l21b6LfYosScPL6M3xxyDQ==",
+            "version": "1.65.1",
+            "resolved": "https://registry.npmjs.org/playwright-core/-/playwright-core-1.65.1.tgz",
+            "integrity": "sha512-hqPpz7blSMPxWVdoeE1yiBSzXsKiVOd2k+kjCvmUywD2GPO2Dd9HfcWnq9NN0GHbNZDFgZ9JfBFr+X5/BLo0qw==",
             "dev": true,
             "license": "Apache-2.0",
             "bin": {
@@ -5079,9 +4984,9 @@
             }
         },
         "node_modules/postcss": {
-            "version": "8.5.31",
-            "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.31.tgz",
-            "integrity": "sha512-YUbWYCgErwnMAVkjUnYa+KlMBzGpHwiIt/DE7f0G33AuX2LH9UcTk6KgWxd3zRU+pN3u/C+Xl3EnMLM4Hea7Sg==",
+            "version": "8.5.33",
+            "resolved": "https://registry.npmjs.org/postcss/-/postcss-8.5.33.tgz",
+            "integrity": "sha512-RVHEU9/Pp1Fnjr/MpAJsZoADukCKhfIi15OunEYiGktIkYLkPVvC1sioWolGDS7XByMTx9m/IGbro0Js13zhnQ==",
             "funding": [
                 {
                     "type": "opencollective",
@@ -5275,9 +5180,9 @@
             }
         },
         "node_modules/react-hook-form": {
-            "version": "7.91.0",
-            "resolved": "https://registry.npmjs.org/react-hook-form/-/react-hook-form-7.91.0.tgz",
-            "integrity": "sha512-5BEBUnCBwa28AFXYTYmOaB/+CSpJ/+CWVASHEvIGUzFdHyUiPHeRhG7r5hOZ8nZi0yP7pbHdFNXO/p31EKTJFQ==",
+            "version": "7.92.0",
+            "resolved": "https://registry.npmjs.org/react-hook-form/-/react-hook-form-7.92.0.tgz",
+            "integrity": "sha512-O5ILyY5fYHN7N13Pfxpe55KboyNFsJdM03BHpshQkClJd8raugiAUGY7VjifITrfhVxyx81ko25azXCoayhf1w==",
             "license": "MIT",
             "engines": {
                 "node": ">=18.0.0"
@@ -5297,25 +5202,24 @@
             }
         },
         "node_modules/react-i18next": {
-            "version": "17.1.9",
-            "resolved": "https://registry.npmjs.org/react-i18next/-/react-i18next-17.1.9.tgz",
-            "integrity": "sha512-OgYqIH13XHPlWTaaI795Dz+k2AdKnXcOxNQVnf750T8Ij0TYWp1nYvXRpoJBulPqlyk2OAbn1PM4tFKiIj/byA==",
+            "version": "18.0.3",
+            "resolved": "https://registry.npmjs.org/react-i18next/-/react-i18next-18.0.3.tgz",
+            "integrity": "sha512-S84rtVuaKuiRtoCOspbGEaDlFjka+KvK/A5YCOr4LQ41XF3iJOrJ5rqQTD/jJHFVUf6X1i4ZMN5PGGgpz8NN6g==",
             "license": "MIT",
             "dependencies": {
-                "@babel/runtime": "^7.29.7",
-                "html-parse-stringify": "^4.0.1",
-                "use-sync-external-store": "^1.6.0"
+                "html-parse-stringify": "^4.0.1"
+            },
+            "engines": {
+                "node": ">=22"
             },
             "peerDependencies": {
-                "i18next": ">= 26.2.0",
-                "react": ">= 16.8.0",
+                "@types/react": "*",
+                "i18next": ">= 27.0.1",
+                "react": ">= 18.0.0",
                 "typescript": "^5 || ^6 || ^7"
             },
             "peerDependenciesMeta": {
-                "react-dom": {
-                    "optional": true
-                },
-                "react-native": {
+                "@types/react": {
                     "optional": true
                 },
                 "typescript": {
@@ -5378,9 +5282,9 @@
             }
         },
         "node_modules/react-router": {
-            "version": "7.18.4",
-            "resolved": "https://registry.npmjs.org/react-router/-/react-router-7.18.4.tgz",
-            "integrity": "sha512-PUPQcMhMGRAslLcvtlPz/kmzBEWPhLdgLFrL7pLNepBL6dX0lWj4WD2cUYVgYCuT3jxvghYFg81cDTj44DhetQ==",
+            "version": "7.18.7",
+            "resolved": "https://registry.npmjs.org/react-router/-/react-router-7.18.7.tgz",
+            "integrity": "sha512-nXl672FFobymVY/Ywbo0DnlXV/+VXOB5pOslCeuVqoegwwL7sau2yASdyGoWHvPRxAoqUBrAiFZRdli4nT7Wow==",
             "license": "MIT",
             "dependencies": {
                 "cookie": "^1.0.1",
@@ -5390,22 +5294,26 @@
                 "node": ">=20.0.0"
             },
             "peerDependencies": {
+                "@types/react": ">=18",
                 "react": ">=18",
                 "react-dom": ">=18"
             },
             "peerDependenciesMeta": {
+                "@types/react": {
+                    "optional": true
+                },
                 "react-dom": {
                     "optional": true
                 }
             }
         },
         "node_modules/react-router-dom": {
-            "version": "7.18.4",
-            "resolved": "https://registry.npmjs.org/react-router-dom/-/react-router-dom-7.18.4.tgz",
-            "integrity": "sha512-yrfmJHIpDG7taCpqKjT1G5B6q3O2K+RN8/fgNf0lTjCwiPbQ0ei6vXX9ZjQR+7ld8Tr7Z5xmyMnZ8YJrphWQUw==",
+            "version": "7.18.7",
+            "resolved": "https://registry.npmjs.org/react-router-dom/-/react-router-dom-7.18.7.tgz",
+            "integrity": "sha512-EBWBKV1TjvScebAIvidowN0Bfh9Bg7p54IDBRVJkFXz0wBKTBblDNLxUvCewx/GdzTiC7VWV/MOjWqsLWEMygA==",
             "license": "MIT",
             "dependencies": {
-                "react-router": "7.18.4"
+                "react-router": "7.18.7"
             },
             "engines": {
                 "node": ">=20.0.0"
@@ -5438,9 +5346,9 @@
             }
         },
         "node_modules/react-virtuoso": {
-            "version": "4.18.19",
-            "resolved": "https://registry.npmjs.org/react-virtuoso/-/react-virtuoso-4.18.19.tgz",
-            "integrity": "sha512-dewyZisA5IiQTldh7eHM5KpI+qxi0nKRVYi2iM01XmPkNa5tjvVUKJKAIc6ted1hAK1/NFlXuhXpVYqGHHdcdQ==",
+            "version": "4.18.24",
+            "resolved": "https://registry.npmjs.org/react-virtuoso/-/react-virtuoso-4.18.24.tgz",
+            "integrity": "sha512-vZsE3qrSrDMkGCv/xoFR0HvkdAYP7WFlZHRH9+uELwtSDM4PLNrPefusgEW7MepcHmwYnrHCdMth2EuJXI/0KA==",
             "license": "MIT",
             "peerDependencies": {
                 "react": ">=16 || >=17 || >= 18 || >= 19",
@@ -5492,13 +5400,13 @@
             }
         },
         "node_modules/rolldown": {
-            "version": "1.2.15",
-            "resolved": "https://registry.npmjs.org/rolldown/-/rolldown-1.2.15.tgz",
-            "integrity": "sha512-6odND+fel5zVw3I4Yc2e69gvguDnX0CAAGiNDZSq4ik5WUcaLrkD2GLuog0XcODbor31hZ5ayEMgVDno+KPV5g==",
+            "version": "1.3.4",
+            "resolved": "https://registry.npmjs.org/rolldown/-/rolldown-1.3.4.tgz",
+            "integrity": "sha512-p2rq4bfBmF0M6yaR8+A89fbkBQynZI2fxUW4G07eq9kpctAkpo7q5BZ4X4Mo4XZ7HHROu33cX9PeopUFN6u+2Q==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "@oxc-project/types": "=0.155.0",
+                "@oxc-project/types": "=0.160.0",
                 "@rolldown/pluginutils": "^1.0.0"
             },
             "bin": {
@@ -5508,21 +5416,22 @@
                 "node": "^20.19.0 || >=22.12.0"
             },
             "optionalDependencies": {
-                "@rolldown/binding-android-arm-eabi": "1.2.15",
-                "@rolldown/binding-android-arm64": "1.2.15",
-                "@rolldown/binding-darwin-arm64": "1.2.15",
-                "@rolldown/binding-darwin-x64": "1.2.15",
-                "@rolldown/binding-freebsd-x64": "1.2.15",
-                "@rolldown/binding-linux-arm-gnueabihf": "1.2.15",
-                "@rolldown/binding-linux-arm64-gnu": "1.2.15",
-                "@rolldown/binding-linux-arm64-musl": "1.2.15",
-                "@rolldown/binding-linux-ppc64-gnu": "1.2.15",
-                "@rolldown/binding-linux-s390x-gnu": "1.2.15",
-                "@rolldown/binding-linux-x64-gnu": "1.2.15",
-                "@rolldown/binding-linux-x64-musl": "1.2.15",
-                "@rolldown/binding-openharmony-arm64": "1.2.15",
-                "@rolldown/binding-win32-arm64-msvc": "1.2.15",
-                "@rolldown/binding-win32-x64-msvc": "1.2.15"
+                "@rolldown/binding-android-arm-eabi": "1.3.4",
+                "@rolldown/binding-android-arm64": "1.3.4",
+                "@rolldown/binding-darwin-arm64": "1.3.4",
+                "@rolldown/binding-darwin-x64": "1.3.4",
+                "@rolldown/binding-freebsd-x64": "1.3.4",
+                "@rolldown/binding-linux-arm-gnueabihf": "1.3.4",
+                "@rolldown/binding-linux-arm64-gnu": "1.3.4",
+                "@rolldown/binding-linux-arm64-musl": "1.3.4",
+                "@rolldown/binding-linux-ppc64-gnu": "1.3.4",
+                "@rolldown/binding-linux-s390x-gnu": "1.3.4",
+                "@rolldown/binding-linux-x64-gnu": "1.3.4",
+                "@rolldown/binding-linux-x64-musl": "1.3.4",
+                "@rolldown/binding-openharmony-arm64": "1.3.4",
+                "@rolldown/binding-wasm32-wasi": "1.3.4",
+                "@rolldown/binding-win32-arm64-msvc": "1.3.4",
+                "@rolldown/binding-win32-x64-msvc": "1.3.4"
             }
         },
         "node_modules/saxes": {
@@ -5611,9 +5520,9 @@
             "license": "MIT"
         },
         "node_modules/simple-icons": {
-            "version": "16.36.0",
-            "resolved": "https://registry.npmjs.org/simple-icons/-/simple-icons-16.36.0.tgz",
-            "integrity": "sha512-+VNPPkqSOLidFeSgBKUWX4n50WPpDC09hav+BgS26anIF1oQOlGBb8LvwGR+6fYRjo+B6CiKzNBceMPkSVXANQ==",
+            "version": "16.38.1",
+            "resolved": "https://registry.npmjs.org/simple-icons/-/simple-icons-16.38.1.tgz",
+            "integrity": "sha512-q4JnGp1cgeASp4jzEsmSh/7BD/e2y7aYO8XST+QBEvOJ5wzZ/9WRmKsI+QUwkfPUSiXC+sfh2+QetD38zl3N0g==",
             "funding": [
                 {
                     "type": "opencollective",
@@ -5646,12 +5555,12 @@
             }
         },
         "node_modules/source-map-js": {
-            "version": "1.2.2",
-            "resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.2.2.tgz",
-            "integrity": "sha512-KGj/8Y43x35aZVDtt+J4mK1hoLGHULMYfSkODJNQjNDC3oW1PqPoxMwo0pLUsWM/UEGzON/NxeHywEfNXNP3Vw==",
+            "version": "1.2.4",
+            "resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.2.4.tgz",
+            "integrity": "sha512-J7ZjMvHd9O1fcT/5V09QWaaSl2BbWx3F6O08spde82Namf9UB0GxRVIPiNbVsdKkoizHiSpTodo3vp2bAy91MA==",
             "license": "BSD-3-Clause",
             "engines": {
-                "node": ">=0.10.0"
+                "node": ">=6.0.0"
             }
         },
         "node_modules/std-env": {
@@ -5697,9 +5606,9 @@
             "license": "ISC"
         },
         "node_modules/swagger-typescript-api": {
-            "version": "13.13.0",
-            "resolved": "https://registry.npmjs.org/swagger-typescript-api/-/swagger-typescript-api-13.13.0.tgz",
-            "integrity": "sha512-4CEj48R1Kk3Zvul4c8NVeLOUQ86WIRq1MgqRaB12jKI70IT/UUc4/xn+vd9pWK+I8eRALX2UnUI1ld0YQHn16A==",
+            "version": "13.15.0",
+            "resolved": "https://registry.npmjs.org/swagger-typescript-api/-/swagger-typescript-api-13.15.0.tgz",
+            "integrity": "sha512-oyBvr3WA6yzdh8bW6SUf3CH1mfuBWQW/2hUG1fAeGTikuExkzN7caeK7zU+nyrPbluu19f9HRyII9Sk7KFJpGg==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
@@ -5826,9 +5735,9 @@
             }
         },
         "node_modules/tailwind-merge": {
-            "version": "3.7.0",
-            "resolved": "https://registry.npmjs.org/tailwind-merge/-/tailwind-merge-3.7.0.tgz",
-            "integrity": "sha512-XPPUyAc+cvspz3lHTcR/QgPfW2A0lv/xQNIjX3HGhLR+Nq2lHaLq5MtTesHn8GUr3W3DguT2KT5x3NVgRtYwmA==",
+            "version": "3.7.1",
+            "resolved": "https://registry.npmjs.org/tailwind-merge/-/tailwind-merge-3.7.1.tgz",
+            "integrity": "sha512-v7y4BV4FUlO8exj/4M5UXKeoowDiuugVUg3tkMNIyOUCOHy5xp8+5aWQeXCtZ2491sUV1YPsVeM9EveZ6/xuZQ==",
             "license": "MIT",
             "funding": {
                 "type": "github",
@@ -5836,9 +5745,9 @@
             }
         },
         "node_modules/tailwindcss": {
-            "version": "4.3.3",
-            "resolved": "https://registry.npmjs.org/tailwindcss/-/tailwindcss-4.3.3.tgz",
-            "integrity": "sha512-gOhV3P7ufE62QDGg1zVaTgCR+EtPv92k2nIhVcVKcLmxT1sUBsQGhnZj175j+MqRt4zLF7ic+sCYjfhxMxj7YQ==",
+            "version": "4.3.5",
+            "resolved": "https://registry.npmjs.org/tailwindcss/-/tailwindcss-4.3.5.tgz",
+            "integrity": "sha512-FcQk9BuffmEHJP2G0XmB2SplU1aLTI7j07Kunk+U74Ny+XiWOtzXz9aujFZ/avntw1e2cOv/3PkgzflQ7gX2vQ==",
             "license": "MIT"
         },
         "node_modules/tailwindcss-animate": {
@@ -5851,9 +5760,9 @@
             }
         },
         "node_modules/tapable": {
-            "version": "2.3.3",
-            "resolved": "https://registry.npmjs.org/tapable/-/tapable-2.3.3.tgz",
-            "integrity": "sha512-uxc/zpqFg6x7C8vOE7lh6Lbda8eEL9zmVm/PLeTPBRhh1xCgdWaQ+J1CUieGpIfm2HdtsUpRv+HshiasBMcc6A==",
+            "version": "2.3.4",
+            "resolved": "https://registry.npmjs.org/tapable/-/tapable-2.3.4.tgz",
+            "integrity": "sha512-NHFiWnAbMJxNNpBwiO7jJVGDuqMxT9/oV8v57RR+fgBQShkJil5inGD8/xWy0hjLyHQyX1tu27QANhlz3KBqCg==",
             "license": "MIT",
             "engines": {
                 "node": ">=6"
@@ -5864,9 +5773,9 @@
             }
         },
         "node_modules/tinybench": {
-            "version": "6.2.2",
-            "resolved": "https://registry.npmjs.org/tinybench/-/tinybench-6.2.2.tgz",
-            "integrity": "sha512-nIZ2N2dFpjBsg2hgitKu7mA+FvsIJuGJOwysRngmVRRmWgR/UyPjwJj8c/fT/dhm8EkHnF5EOogRf+0Z2qrimA==",
+            "version": "6.2.5",
+            "resolved": "https://registry.npmjs.org/tinybench/-/tinybench-6.2.5.tgz",
+            "integrity": "sha512-b/8GRMdnY4cqkfCLyaFpTGIv1qwfi3oT0mWaepwT++6Z/ZrYehNfZZ2JDKVLKGhNoEkS3IIB1ELtCT0XS5DtOA==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -5874,9 +5783,9 @@
             }
         },
         "node_modules/tinyexec": {
-            "version": "1.3.1",
-            "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.3.1.tgz",
-            "integrity": "sha512-GCvB3aoys96IuDFBMcTB46JOR6mdMtAToqwiW8JlWhsoh1mhHi/xn9ss/Dg7N555GiJyEt2qzoG/NHCwM6h1EA==",
+            "version": "1.4.0",
+            "resolved": "https://registry.npmjs.org/tinyexec/-/tinyexec-1.4.0.tgz",
+            "integrity": "sha512-PV6lIcJQh57aFeJDwx16JNHmgFRh5xguzallrDW1qe8nAghYgr5MKz2K5k7wEyV/ygZhdnIAP8+HZSarHPBCsg==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -5901,29 +5810,29 @@
             }
         },
         "node_modules/tldts": {
-            "version": "7.4.19",
-            "resolved": "https://registry.npmjs.org/tldts/-/tldts-7.4.19.tgz",
-            "integrity": "sha512-48dH6aSpQnpbzDUc4vIQZ1VjB8tkK+e8c1yx05/SZK+rkssgjEOlxDd/yU8/a4vGYQ9vRgJr9dwMq9TJ0b3X2Q==",
+            "version": "7.6.2",
+            "resolved": "https://registry.npmjs.org/tldts/-/tldts-7.6.2.tgz",
+            "integrity": "sha512-IylRLICacWmPVf5tQIOvKkZzf2Vp8qJT3bAZox+3bWXj5P/pn45PC1a9l86loP7D/ywbSt/h/NnyIoR0fg4utA==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
-                "tldts-core": "^7.4.19"
+                "tldts-core": "^7.6.2"
             },
             "bin": {
                 "tldts": "bin/cli.js"
             }
         },
         "node_modules/tldts-core": {
-            "version": "7.4.19",
-            "resolved": "https://registry.npmjs.org/tldts-core/-/tldts-core-7.4.19.tgz",
-            "integrity": "sha512-goNXV6Ho9TIOfpJZanTd6CKG5DyYgYAL+k+22T0SLh8l6+KHIfBUPFuePuSZv05UttIaaLmI9tb7TmGIdK5AkQ==",
+            "version": "7.6.2",
+            "resolved": "https://registry.npmjs.org/tldts-core/-/tldts-core-7.6.2.tgz",
+            "integrity": "sha512-/ZG+gignPzfgtpWNnbS7AKcU1ptt9jDqhIlr7vHOaw/Psz6HjXyB2CeFS3RrUGYwER/Q4F6IS8+9rZuYfRUz+Q==",
             "dev": true,
             "license": "MIT"
         },
         "node_modules/tough-cookie": {
-            "version": "6.0.2",
-            "resolved": "https://registry.npmjs.org/tough-cookie/-/tough-cookie-6.0.2.tgz",
-            "integrity": "sha512-exgYmnmL/sJpR3upZfXG5PoatXQii55xAiXGXzY+sROLZ/Y+SLcp9PgJNI9Vz37HpQ74WvDcLT8eqm+kV3FzrA==",
+            "version": "6.1.0",
+            "resolved": "https://registry.npmjs.org/tough-cookie/-/tough-cookie-6.1.0.tgz",
+            "integrity": "sha512-FTxc8u8Kl2tz0Lat1u8ksvcy8bwHRyEMawwTWybo51JqaC6O7SvfuhAKg+Ld6VqyIe2QRJBzY9HA7y2WyFRT2w==",
             "dev": true,
             "license": "BSD-3-Clause",
             "dependencies": {
@@ -5947,9 +5856,9 @@
             }
         },
         "node_modules/tslib": {
-            "version": "2.8.1",
-            "resolved": "https://registry.npmjs.org/tslib/-/tslib-2.8.1.tgz",
-            "integrity": "sha512-oJFu94HQb+KVduSUQL7wnpmqnfmLsOA/nAh6b6EH0wCEoK0/mPeXU6c3wKDV83MkOuHPRHtSXKKU99IBazS/2w==",
+            "version": "2.9.1",
+            "resolved": "https://registry.npmjs.org/tslib/-/tslib-2.9.1.tgz",
+            "integrity": "sha512-a4Ux9VKuIMHsOS7ENbEq6hK2ZGYIT27Rtl0E4eD9KqwxhKiQeMZE/9xb3IdYwWaSOyIBQLExhQgXDTYoiCxnWA==",
             "license": "0BSD"
         },
         "node_modules/type-fest": {
@@ -6004,9 +5913,9 @@
             }
         },
         "node_modules/undici": {
-            "version": "8.12.3",
-            "resolved": "https://registry.npmjs.org/undici/-/undici-8.12.3.tgz",
-            "integrity": "sha512-+fdndUTwBP86cVjihTp21hZHo7d6oj1c/47XPA3lL8mM0XHs+C4EkcjmgRsFnFk2f/UONGDy9ItBItmXsLOQHw==",
+            "version": "8.14.0",
+            "resolved": "https://registry.npmjs.org/undici/-/undici-8.14.0.tgz",
+            "integrity": "sha512-MqM6wqORYo0jb1WFUwFKZTFWFz6VeBMPj9op5Hq+RvlrQjISQCyLEfx5+/iqOLWC/LL1HliJ5t0NP1BgYpXeVQ==",
             "dev": true,
             "license": "MIT",
             "engines": {
@@ -6021,9 +5930,9 @@
             "license": "MIT"
         },
         "node_modules/update-browserslist-db": {
-            "version": "1.3.4",
-            "resolved": "https://registry.npmjs.org/update-browserslist-db/-/update-browserslist-db-1.3.4.tgz",
-            "integrity": "sha512-t8wonIOdQyOjtPd2VktlBu6QjTVTks6v8bSi7kd0r2Vll8TK1JYDZtRRdbmCHOAMphkZgrzK+L+vXK4pyZ8t4A==",
+            "version": "1.4.0",
+            "resolved": "https://registry.npmjs.org/update-browserslist-db/-/update-browserslist-db-1.4.0.tgz",
+            "integrity": "sha512-WPJuOnjI9FWDct4fB+ej4Mz8opLaw5CDcZ2t44tFZ0vIQVYWzBhWR3mkixuUj/A7+vY4V9+ApOZ2YYLwdgq46w==",
             "dev": true,
             "funding": [
                 {
@@ -6117,16 +6026,16 @@
             }
         },
         "node_modules/vite": {
-            "version": "8.3.5",
-            "resolved": "https://registry.npmjs.org/vite/-/vite-8.3.5.tgz",
-            "integrity": "sha512-z1YpjieJ9g0ebTmQpLBv/oq9E3F9EIlOe+7LahW8SrE3LTiG3udBRUXQOlYXP9b+IC2q2phHeVxj9xGlw34OEQ==",
+            "version": "8.4.0",
+            "resolved": "https://registry.npmjs.org/vite/-/vite-8.4.0.tgz",
+            "integrity": "sha512-X2nUJg+9cutlz3hzqyO6p+WTwk9H257DjwAEf9EQYUFrQbDItmetadi9gYmb+l7VDy4r3VXLUnmLTwuPmzejDw==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
                 "lightningcss": "^1.33.0",
                 "picomatch": "^4.0.7",
-                "postcss": "^8.5.30",
-                "rolldown": "~1.2.14",
+                "postcss": "^8.5.33",
+                "rolldown": "~1.3.2",
                 "tinyglobby": "^0.2.17"
             },
             "bin": {
@@ -6139,7 +6048,8 @@
                 "url": "https://github.com/vitejs/vite?sponsor=1"
             },
             "optionalDependencies": {
-                "fsevents": "~2.3.3"
+                "fsevents": "~2.3.3",
+                "napi-windows-process-start-time": "^0.1.0"
             },
             "peerDependencies": {
                 "@types/node": "^20.19.0 || >=22.12.0",
@@ -6194,296 +6104,23 @@
                 }
             }
         },
-        "node_modules/vite/node_modules/lightningcss": {
-            "version": "1.33.0",
-            "resolved": "https://registry.npmjs.org/lightningcss/-/lightningcss-1.33.0.tgz",
-            "integrity": "sha512-WkUDrojuJs0xkgGf2udWxa3yGBRxPtxUkB79i6aCZLRgc7PM8fZe9TosfPDcvEpQZbuFASnHYmRLBLUbmLOIIA==",
-            "dev": true,
-            "license": "MPL-2.0",
-            "dependencies": {
-                "detect-libc": "^2.0.3"
-            },
-            "engines": {
-                "node": ">= 12.0.0"
-            },
-            "funding": {
-                "type": "opencollective",
-                "url": "https://opencollective.com/parcel"
-            },
-            "optionalDependencies": {
-                "lightningcss-android-arm64": "1.33.0",
-                "lightningcss-darwin-arm64": "1.33.0",
-                "lightningcss-darwin-x64": "1.33.0",
-                "lightningcss-freebsd-x64": "1.33.0",
-                "lightningcss-linux-arm-gnueabihf": "1.33.0",
-                "lightningcss-linux-arm64-gnu": "1.33.0",
-                "lightningcss-linux-arm64-musl": "1.33.0",
-                "lightningcss-linux-x64-gnu": "1.33.0",
-                "lightningcss-linux-x64-musl": "1.33.0",
-                "lightningcss-win32-arm64-msvc": "1.33.0",
-                "lightningcss-win32-x64-msvc": "1.33.0"
-            }
-        },
-        "node_modules/vite/node_modules/lightningcss-android-arm64": {
-            "version": "1.33.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-android-arm64/-/lightningcss-android-arm64-1.33.0.tgz",
-            "integrity": "sha512-gEpRTalKdosp4Bb8qWtc2iOgE5SeIHlpS1up9bFq2wAyYhl1UdTObYiHe98zEM9SQvSoqQZ1IQD0JNpg3Ml5pg==",
-            "cpu": [
-                "arm64"
-            ],
-            "dev": true,
-            "license": "MPL-2.0",
-            "optional": true,
-            "os": [
-                "android"
-            ],
-            "engines": {
-                "node": ">= 12.0.0"
-            },
-            "funding": {
-                "type": "opencollective",
-                "url": "https://opencollective.com/parcel"
-            }
-        },
-        "node_modules/vite/node_modules/lightningcss-darwin-arm64": {
-            "version": "1.33.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-darwin-arm64/-/lightningcss-darwin-arm64-1.33.0.tgz",
-            "integrity": "sha512-Sciaz8eenNTKn9b3t7+xr0ipTp9YxKQY4npwQ3mrRuL0BAVHBLyZxofhaKBAVtzmtRZ/zTyo0/to4B1uWG/Djg==",
-            "cpu": [
-                "arm64"
-            ],
-            "dev": true,
-            "license": "MPL-2.0",
-            "optional": true,
-            "os": [
-                "darwin"
-            ],
-            "engines": {
-                "node": ">= 12.0.0"
-            },
-            "funding": {
-                "type": "opencollective",
-                "url": "https://opencollective.com/parcel"
-            }
-        },
-        "node_modules/vite/node_modules/lightningcss-darwin-x64": {
-            "version": "1.33.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-darwin-x64/-/lightningcss-darwin-x64-1.33.0.tgz",
-            "integrity": "sha512-Z5UPAxzrjlWNNyGy6i65cJzzvgJ5D3T6wMvs+gWpY9d7qRhANrxqAp6LhxIgZhWEw18RfJTGcRxjuLIBr+m8XQ==",
-            "cpu": [
-                "x64"
-            ],
-            "dev": true,
-            "license": "MPL-2.0",
-            "optional": true,
-            "os": [
-                "darwin"
-            ],
-            "engines": {
-                "node": ">= 12.0.0"
-            },
-            "funding": {
-                "type": "opencollective",
-                "url": "https://opencollective.com/parcel"
-            }
-        },
-        "node_modules/vite/node_modules/lightningcss-freebsd-x64": {
-            "version": "1.33.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-freebsd-x64/-/lightningcss-freebsd-x64-1.33.0.tgz",
-            "integrity": "sha512-QQM/Ti/hQajJwCY+RiWuCZ9sdtI/XQk7nDK5vC8kkdwixezOlDgvDx7+RT+QjK6FcFT4MpsuoBnHIo/O3StRRg==",
-            "cpu": [
-                "x64"
-            ],
-            "dev": true,
-            "license": "MPL-2.0",
-            "optional": true,
-            "os": [
-                "freebsd"
-            ],
-            "engines": {
-                "node": ">= 12.0.0"
-            },
-            "funding": {
-                "type": "opencollective",
-                "url": "https://opencollective.com/parcel"
-            }
-        },
-        "node_modules/vite/node_modules/lightningcss-linux-arm-gnueabihf": {
-            "version": "1.33.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-linux-arm-gnueabihf/-/lightningcss-linux-arm-gnueabihf-1.33.0.tgz",
-            "integrity": "sha512-N7FVBe6iS24MlM6R/4RBTxGhQheZGs7tiQ9U32UtF75NzP5Q7xWPRqLBCKxlRQRk3rY1jCIPLzx7WzOhuUIRLQ==",
-            "cpu": [
-                "arm"
-            ],
-            "dev": true,
-            "license": "MPL-2.0",
-            "optional": true,
-            "os": [
-                "linux"
-            ],
-            "engines": {
-                "node": ">= 12.0.0"
-            },
-            "funding": {
-                "type": "opencollective",
-                "url": "https://opencollective.com/parcel"
-            }
-        },
-        "node_modules/vite/node_modules/lightningcss-linux-arm64-gnu": {
-            "version": "1.33.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-linux-arm64-gnu/-/lightningcss-linux-arm64-gnu-1.33.0.tgz",
-            "integrity": "sha512-j2v/itmy4HlNxlc6voKXYgBqNi0Ng2LShg4z7GufpEgs05P+2suBVyi9I6YHq5uoVFx9ETin3eCEhLVyXGQnKg==",
-            "cpu": [
-                "arm64"
-            ],
-            "dev": true,
-            "libc": [
-                "glibc"
-            ],
-            "license": "MPL-2.0",
-            "optional": true,
-            "os": [
-                "linux"
-            ],
-            "engines": {
-                "node": ">= 12.0.0"
-            },
-            "funding": {
-                "type": "opencollective",
-                "url": "https://opencollective.com/parcel"
-            }
-        },
-        "node_modules/vite/node_modules/lightningcss-linux-arm64-musl": {
-            "version": "1.33.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-linux-arm64-musl/-/lightningcss-linux-arm64-musl-1.33.0.tgz",
-            "integrity": "sha512-yiO5ROMuYQgXbC60yjZU5CYSFZGKXL0HFATXt9mHJn1+zW55oCtMI9NfcVhYLMFDL7gV7oBPon/EmMMGg2OvtQ==",
-            "cpu": [
-                "arm64"
-            ],
-            "dev": true,
-            "libc": [
-                "musl"
-            ],
-            "license": "MPL-2.0",
-            "optional": true,
-            "os": [
-                "linux"
-            ],
-            "engines": {
-                "node": ">= 12.0.0"
-            },
-            "funding": {
-                "type": "opencollective",
-                "url": "https://opencollective.com/parcel"
-            }
-        },
-        "node_modules/vite/node_modules/lightningcss-linux-x64-gnu": {
-            "version": "1.33.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-linux-x64-gnu/-/lightningcss-linux-x64-gnu-1.33.0.tgz",
-            "integrity": "sha512-ar+Ju7LmcN0Jo4FpL4hpFybwNG9/3A/Br5KW2n2jyODg3MEZXaDYADdemoNS+BDNfMgKvylJLj4S5tyRActuAg==",
-            "cpu": [
-                "x64"
-            ],
-            "dev": true,
-            "libc": [
-                "glibc"
-            ],
-            "license": "MPL-2.0",
-            "optional": true,
-            "os": [
-                "linux"
-            ],
-            "engines": {
-                "node": ">= 12.0.0"
-            },
-            "funding": {
-                "type": "opencollective",
-                "url": "https://opencollective.com/parcel"
-            }
-        },
-        "node_modules/vite/node_modules/lightningcss-linux-x64-musl": {
-            "version": "1.33.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-linux-x64-musl/-/lightningcss-linux-x64-musl-1.33.0.tgz",
-            "integrity": "sha512-RYiYbkokw0trfKqqzfF55lginwEPrD3OJDfTuJzFs1MK6iFnDenaz1fqLLtX4ITG3OktJQXOeTaw1awrBAlZPw==",
-            "cpu": [
-                "x64"
-            ],
-            "dev": true,
-            "libc": [
-                "musl"
-            ],
-            "license": "MPL-2.0",
-            "optional": true,
-            "os": [
-                "linux"
-            ],
-            "engines": {
-                "node": ">= 12.0.0"
-            },
-            "funding": {
-                "type": "opencollective",
-                "url": "https://opencollective.com/parcel"
-            }
-        },
-        "node_modules/vite/node_modules/lightningcss-win32-arm64-msvc": {
-            "version": "1.33.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-win32-arm64-msvc/-/lightningcss-win32-arm64-msvc-1.33.0.tgz",
-            "integrity": "sha512-1K+MPfLSFVpphzpdbfkhlWk6wBrTObBzS2T6db10PNOZgR9GoVsAWzwNyuhUYYbTp23j+4RrncfujZ4uAzXvwA==",
-            "cpu": [
-                "arm64"
-            ],
-            "dev": true,
-            "license": "MPL-2.0",
-            "optional": true,
-            "os": [
-                "win32"
-            ],
-            "engines": {
-                "node": ">= 12.0.0"
-            },
-            "funding": {
-                "type": "opencollective",
-                "url": "https://opencollective.com/parcel"
-            }
-        },
-        "node_modules/vite/node_modules/lightningcss-win32-x64-msvc": {
-            "version": "1.33.0",
-            "resolved": "https://registry.npmjs.org/lightningcss-win32-x64-msvc/-/lightningcss-win32-x64-msvc-1.33.0.tgz",
-            "integrity": "sha512-OlEICDx/Xl0FqSp4bry8zFnCvGpig3Gl4gCquvYwHuqJKEC1+n9NgDniFvqHGmMv1ZkqDJrDqKKSykTDX+ehuA==",
-            "cpu": [
-                "x64"
-            ],
-            "dev": true,
-            "license": "MPL-2.0",
-            "optional": true,
-            "os": [
-                "win32"
-            ],
-            "engines": {
-                "node": ">= 12.0.0"
-            },
-            "funding": {
-                "type": "opencollective",
-                "url": "https://opencollective.com/parcel"
-            }
-        },
         "node_modules/vitest": {
-            "version": "5.0.5",
-            "resolved": "https://registry.npmjs.org/vitest/-/vitest-5.0.5.tgz",
-            "integrity": "sha512-cPODOMF8YnkiiYtDdHo6n4wWmBrOBBbOIYH2d33M4l3CdNn72h+qMmO6uXffUN6A5AZFXNND/d+krS9mgkXRfg==",
+            "version": "5.1.2",
+            "resolved": "https://registry.npmjs.org/vitest/-/vitest-5.1.2.tgz",
+            "integrity": "sha512-VIa2wXV208WraXUbzH+dQUrGcFpPuaiRA8HlhXS8R6/sy9cynw6OMqGj8fmAlH1hot7huTCtWUE14+FdXU3eLw==",
             "dev": true,
             "license": "MIT",
             "dependencies": {
                 "@types/chai": "^5.2.2",
-                "@vitest/mocker": "5.0.5",
+                "@vitest/mocker": "5.1.2",
                 "chai": "^6.3.0",
                 "es-module-lexer": "^2.3.2",
                 "expect-type": "^1.4.0",
-                "magic-string": "^1.4.3",
+                "magic-string": "^1.4.5",
                 "obug": "^3.0.0",
                 "picomatch": "^4.0.7",
                 "std-env": "^4.3.0",
-                "tinybench": "^6.2.2",
+                "tinybench": "^6.2.3",
                 "tinyexec": "^1.3.1",
                 "tinyglobby": "^0.2.17",
                 "why-is-node-running": "3.2.1"
@@ -6501,12 +6138,12 @@
                 "@edge-runtime/vm": "*",
                 "@opentelemetry/api": "^1.9.0",
                 "@types/node": "^22.0.0 || >=24.0.0",
-                "@vitest/browser-playwright": "5.0.5",
-                "@vitest/browser-preview": "5.0.5",
+                "@vitest/browser-playwright": "5.1.2",
+                "@vitest/browser-preview": "5.1.2",
                 "@vitest/browser-webdriverio": "^5.0.0-beta.5 || >=5.0.0",
-                "@vitest/coverage-istanbul": "5.0.5",
-                "@vitest/coverage-v8": "5.0.5",
-                "@vitest/ui": "5.0.5",
+                "@vitest/coverage-istanbul": "5.1.2",
+                "@vitest/coverage-v8": "5.1.2",
+                "@vitest/ui": "5.1.2",
                 "happy-dom": "*",
                 "jsdom": "*",
                 "vite": "^6.4.0 || ^7.0.0 || ^8.0.0"
@@ -6550,16 +6187,6 @@
                 }
             }
         },
-        "node_modules/vitest/node_modules/magic-string": {
-            "version": "1.4.4",
-            "resolved": "https://registry.npmjs.org/magic-string/-/magic-string-1.4.4.tgz",
-            "integrity": "sha512-jQz9sVhrZuphH4NrAIHSgkDJCluQO7Ioi4KGRLa7aTUjAODQ13hENX0YIytqYE/rIkO485gQG2LeBxJaW53kkQ==",
-            "dev": true,
-            "license": "MIT",
-            "dependencies": {
-                "@jridgewell/sourcemap-codec": "^1.6.0"
-            }
-        },
         "node_modules/w3c-xmlserializer": {
             "version": "6.0.0",
             "resolved": "https://registry.npmjs.org/w3c-xmlserializer/-/w3c-xmlserializer-6.0.0.tgz",
@@ -6783,9 +6410,9 @@
             }
         },
         "node_modules/zustand": {
-            "version": "5.0.16",
-            "resolved": "https://registry.npmjs.org/zustand/-/zustand-5.0.16.tgz",
-            "integrity": "sha512-Uv7e327ihlCfayfja3hDc0M64Upev1LWBKpRobdK4NyovDDPeeX4imWXc/wzC1yc6fkYPoAY/ncKVPAs2jrtQw==",
+            "version": "5.1.0",
+            "resolved": "https://registry.npmjs.org/zustand/-/zustand-5.1.0.tgz",
+            "integrity": "sha512-ciJZlP48M1PTQbVQq81CGVFxHTLpZNrFjKqwjtCU34AWuXTZT/jrF3p9+fI84Cf1eSCMLapxqBy/SNTfwOBuqA==",
             "license": "MIT",
             "engines": {
                 "node": ">=12.20.0"
diff --git a/pkgs/by-name/ne/nezha-theme-admin/package.nix b/pkgs/by-name/ne/nezha-theme-admin/package.nix
index adaa27b51d1e..b6d646b63144 100644
--- a/pkgs/by-name/ne/nezha-theme-admin/package.nix
+++ b/pkgs/by-name/ne/nezha-theme-admin/package.nix
@@ -6,13 +6,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "nezha-theme-admin";
-  version = "2.6.1";
+  version = "2.7.1";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "admin-frontend";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rLavWiGNyBjpbaFAsetmWAJvYXdzHLYawlHOUzhQ4/U=";
+    hash = "sha256-Qd/nRlsDaBK2JgDPjtma+P6Juf4Yr0I1R2Rht0WVi/0=";
   };
 
   # TODO: Remove after upstream fixes resolved missing.
@@ -20,7 +20,7 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-6qQcsiIglaUcvdqcU6lm5MXNvfL0CvzZmC2TETWUXPI=";
+  npmDepsHash = "sha256-sl9RYa07pIj/Fyj6GjYnOkCLrwSouf7NGjdxCC5sKV8=";
   npmFlags = [ "--legacy-peer-deps" ];
   npmPackFlags = [ "--ignore-scripts" ];
   npmBuildScript = "build-ignore-error";
