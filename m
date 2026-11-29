From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dataform: 3.1.5 -> 3.1.8
Date: Sun, 29 Nov 2026 18:00:50 +0000
Message-ID: <595153.patch.3c768acce752@nixpkgs.nixlore.dev>
In-Reply-To: <595153@nixpkgs.nixlore.dev>
References: <595153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595153/commits/3c768acce752b442680aade44ab0a6b7f35a8e0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dataform/package-lock.json | 111 +++++++++++----------
 pkgs/by-name/da/dataform/package.nix       |   6 +-
 2 files changed, 60 insertions(+), 57 deletions(-)

diff --git a/pkgs/by-name/da/dataform/package-lock.json b/pkgs/by-name/da/dataform/package-lock.json
index a85312f94a31..63de23d8c551 100644
--- a/pkgs/by-name/da/dataform/package-lock.json
+++ b/pkgs/by-name/da/dataform/package-lock.json
@@ -1,25 +1,25 @@
 {
     "name": "@dataform/cli",
-    "version": "3.1.5",
+    "version": "3.1.8",
     "lockfileVersion": 3,
     "requires": true,
     "packages": {
         "": {
             "name": "@dataform/cli",
-            "version": "3.1.5",
+            "version": "3.1.8",
             "license": "Apache-2.0",
             "dependencies": {
                 "@google-cloud/bigquery": "~8.3.0",
                 "@google-cloud/lineage": "^2.1.1",
                 "chokidar": "^4.0.3",
-                "deepmerge": "^4.2.2",
                 "fs-extra": "^9.0.0",
-                "glob": "13.0.6",
+                "glob": "14.0.3",
                 "google-auth-library": "~10.5.0",
                 "google-sql-syntax-ts": "^1.0.3",
                 "ignore": "^7.0.8",
                 "js-beautify": "1.15.4",
                 "js-yaml": "^4.3.2",
+                "long": "^4.0.0",
                 "moo": "^0.5.0",
                 "object-sizeof": "^1.6.1",
                 "parse-duration": "2.1.6",
@@ -27,7 +27,6 @@
                 "protobufjs": "^7.6.5",
                 "readline-sync": "^1.4.9",
                 "semver": "^7.5.2",
-                "tarjan-graph": "^2.0.0",
                 "tmp": "^0.2.7",
                 "typeid-js": "0.3.0",
                 "untildify": "^4.0.0",
@@ -232,6 +231,12 @@
                 "node": ">=12"
             }
         },
+        "node_modules/@grpc/proto-loader/node_modules/long": {
+            "version": "5.3.2",
+            "resolved": "https://registry.npmjs.org/long/-/long-5.3.2.tgz",
+            "integrity": "sha512-mNAgZ1GmyNhD7AuqnTG3/VQ26o760+ZYBPKjPvugO8+nLbYfX6TVpJPseBvopbdY+qpZ/lKUnmEc1LeZYS3QAA==",
+            "license": "Apache-2.0"
+        },
         "node_modules/@grpc/proto-loader/node_modules/yargs": {
             "version": "17.7.3",
             "resolved": "https://registry.npmjs.org/yargs/-/yargs-17.7.3.tgz",
@@ -355,6 +360,12 @@
                 "url": "https://github.com/chalk/wrap-ansi?sponsor=1"
             }
         },
+        "node_modules/@isaacs/nonrecursive-glob-match": {
+            "version": "1.1.0",
+            "resolved": "https://registry.npmjs.org/@isaacs/nonrecursive-glob-match/-/nonrecursive-glob-match-1.1.0.tgz",
+            "integrity": "sha512-GPm/Dbvk5RLmhRnxXIa7nTpK0xtl4E0wj0MslsuNiJ1FIROU+2+9lgUC/dgF7Ey4QCWhfEsgxilMRMCdHPfDfw==",
+            "license": "BlueOak-1.0.0"
+        },
         "node_modules/@js-sdsl/ordered-map": {
             "version": "4.4.2",
             "resolved": "https://registry.npmjs.org/@js-sdsl/ordered-map/-/ordered-map-4.4.2.tgz",
@@ -439,9 +450,9 @@
             "license": "BSD-3-Clause"
         },
         "node_modules/@types/node": {
-            "version": "26.6.6",
-            "resolved": "https://registry.npmjs.org/@types/node/-/node-26.6.6.tgz",
-            "integrity": "sha512-MzQj+8Kx3XI40OmUAE6Qoh58ZMNstNNMwn2nfd3qWsfe7nDNSqJNzes4njhz6AHwrSHOffSLwXU6yb474Q4aog==",
+            "version": "26.6.11",
+            "resolved": "https://registry.npmjs.org/@types/node/-/node-26.6.11.tgz",
+            "integrity": "sha512-uUyQ2XLEz+EXh34lmS3GhKrkqn/8FU7KUiKRpk347At2bmnMVWss45yz8b4FG/tUtmV1tV/+TVkITItPROyeeQ==",
             "license": "MIT",
             "dependencies": {
                 "undici-types": "~8.9.0"
@@ -568,9 +579,9 @@
             }
         },
         "node_modules/brace-expansion": {
-            "version": "5.0.13",
-            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.0.13.tgz",
-            "integrity": "sha512-Vh3dmFbc4wZeox7M9I/0L9GfFd83Su4+yCck/OF9Gi/P/dAHn0RT7X4K9R7gMNMhDck3DvhR6QXsnQdjjgwNvQ==",
+            "version": "5.1.0",
+            "resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-5.1.0.tgz",
+            "integrity": "sha512-aa11Dv491GKnYqxaul3aRJ0szew7yMJMfZPnqD44NjGrZXoj62l41OEDDpdpC4eE2P88vBFfLuSyRhpG91NUvg==",
             "license": "MIT",
             "dependencies": {
                 "balanced-match": "^4.0.2"
@@ -673,9 +684,9 @@
             }
         },
         "node_modules/cross-spawn": {
-            "version": "7.0.6",
-            "resolved": "https://registry.npmjs.org/cross-spawn/-/cross-spawn-7.0.6.tgz",
-            "integrity": "sha512-uV2QOWP2nWzsy2aMp8aRibhi9dlzF5Hgh5SHaB9OiTGEyDTiJJyx0uy51QXdyWbtAHNua4XJzUKca3OzKUd3vA==",
+            "version": "7.1.2",
+            "resolved": "https://registry.npmjs.org/cross-spawn/-/cross-spawn-7.1.2.tgz",
+            "integrity": "sha512-8BPK2r+sKWC8sDinRwLwrFMq2lXTBBwzYYEB9LiCznfMurOi4FOvQflq3XOLGG+HPdMSVpe+k/s96+AtDEOgPg==",
             "license": "MIT",
             "dependencies": {
                 "path-key": "^3.1.0",
@@ -712,15 +723,6 @@
                 }
             }
         },
-        "node_modules/deepmerge": {
-            "version": "4.3.1",
-            "resolved": "https://registry.npmjs.org/deepmerge/-/deepmerge-4.3.1.tgz",
-            "integrity": "sha512-3sUqbMEc77XqpdNO7FRyRog+eW3ph+GYCbj+rK+uYyRMuwsVy0rMiVtPn+QJlKFvWP/1PYpapqYn0Me2knFn+A==",
-            "license": "MIT",
-            "engines": {
-                "node": ">=0.10.0"
-            }
-        },
         "node_modules/duplexify": {
             "version": "4.1.3",
             "resolved": "https://registry.npmjs.org/duplexify/-/duplexify-4.1.3.tgz",
@@ -954,14 +956,14 @@
             }
         },
         "node_modules/glob": {
-            "version": "13.0.6",
-            "resolved": "https://registry.npmjs.org/glob/-/glob-13.0.6.tgz",
-            "integrity": "sha512-Wjlyrolmm8uDpm/ogGyXZXb1Z+Ca2B8NbJwqBVg0axK9GbBeoS7yGV6vjXnYdGm6X53iehEuxxbyiKp8QmN4Vw==",
+            "version": "14.0.3",
+            "resolved": "https://registry.npmjs.org/glob/-/glob-14.0.3.tgz",
+            "integrity": "sha512-A1vjIwC3qpdCso45Iw127gnp7sPhqgY8lUQhDrArIs+GbmfaaVPFuoyy7WyLT9EPZCRZ7j7aLdwUhQmHWesEow==",
             "license": "BlueOak-1.0.0",
             "dependencies": {
-                "minimatch": "^10.2.2",
+                "minimatch": "^11.0.2",
                 "minipass": "^7.1.3",
-                "path-scurry": "^2.0.2"
+                "path-scurry": "^3.0.0"
             },
             "engines": {
                 "node": "18 || 20 || >=22"
@@ -1122,9 +1124,9 @@
             "license": "BSD-3-Clause"
         },
         "node_modules/ignore": {
-            "version": "7.0.16",
-            "resolved": "https://registry.npmjs.org/ignore/-/ignore-7.0.16.tgz",
-            "integrity": "sha512-52N+Y4HRMOJmbLmr+DqO4iSRyyB7N52gm7PWCT6h0p978+oKbqHCB7gIJIwZvBUsjlSdWbrBFqUSmIFNZMpn0A==",
+            "version": "7.0.17",
+            "resolved": "https://registry.npmjs.org/ignore/-/ignore-7.0.17.tgz",
+            "integrity": "sha512-0c3zcBRlWmcKhcIQWckzkYncJRv5HHB8O32wO/FcWL8DDXWDJgiEF6SX9ThbTv5h/eZ+xJK+VvDjjQ+cQJhp3Q==",
             "license": "MIT",
             "engines": {
                 "node": ">= 4"
@@ -1343,30 +1345,31 @@
             "license": "MIT"
         },
         "node_modules/long": {
-            "version": "5.3.2",
-            "resolved": "https://registry.npmjs.org/long/-/long-5.3.2.tgz",
-            "integrity": "sha512-mNAgZ1GmyNhD7AuqnTG3/VQ26o760+ZYBPKjPvugO8+nLbYfX6TVpJPseBvopbdY+qpZ/lKUnmEc1LeZYS3QAA==",
+            "version": "4.0.0",
+            "resolved": "https://registry.npmjs.org/long/-/long-4.0.0.tgz",
+            "integrity": "sha512-XsP+KhQif4bjX1kbuSiySJFNAehNxgLb6hPRGJ9QsUr8ajHkuXGdrHmFUTUUXhDwVX2R5bY4JNZEwbUiMhV+MA==",
             "license": "Apache-2.0"
         },
         "node_modules/lru-cache": {
-            "version": "11.5.3",
-            "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-11.5.3.tgz",
-            "integrity": "sha512-U4N8FgzmWxc8k1VH8Kr6lQg18U7Fjvby6wXHVRX/ZZ7IwWbRMgrRbP0Wrb5q5NVinryp4SQampHKdvtecItxUg==",
+            "version": "11.5.4",
+            "resolved": "https://registry.npmjs.org/lru-cache/-/lru-cache-11.5.4.tgz",
+            "integrity": "sha512-B8nJCTi8JuSaDBg0tBdnImV6j5O2CXaqKfdj24ZTCFbyivN8KZ2Z+RL3aHjwJAfLutD9cNnObG4SIgW4gMufiw==",
             "license": "BlueOak-1.0.0",
             "engines": {
                 "node": "20 || >=22"
             }
         },
         "node_modules/minimatch": {
-            "version": "10.2.6",
-            "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-10.2.6.tgz",
-            "integrity": "sha512-vpLQEs+VLCr1nU0BXS07maYoFwlDAH0gngQuuttxIwutDFEMHq2blX+8vpgxDdK3J1PwjCJiep77OitTZ4Ll1A==",
+            "version": "11.0.9",
+            "resolved": "https://registry.npmjs.org/minimatch/-/minimatch-11.0.9.tgz",
+            "integrity": "sha512-KCFkfyjqerNlSstjlhIGNXIKZGA/6O4V4RlhZ+Dsr621SPPw0mzlypE9D9ZOoPiVefHID+j7/XuMMlqfD/F60Q==",
             "license": "BlueOak-1.0.0",
             "dependencies": {
-                "brace-expansion": "^5.0.8"
+                "@isaacs/nonrecursive-glob-match": "^1.1.0",
+                "brace-expansion": "^5.0.12"
             },
             "engines": {
-                "node": "18 || 20 || >=22"
+                "node": "20 || >=22"
             },
             "funding": {
                 "url": "https://github.com/sponsors/isaacs"
@@ -1516,9 +1519,9 @@
             }
         },
         "node_modules/path-scurry": {
-            "version": "2.0.2",
-            "resolved": "https://registry.npmjs.org/path-scurry/-/path-scurry-2.0.2.tgz",
-            "integrity": "sha512-3O/iVVsJAPsOnpwWIeD+d6z/7PmqApyQePUtCndjatj/9I5LylHvt5qluFaBT3I5h3r1ejfR056c+FCv+NnNXg==",
+            "version": "3.0.3",
+            "resolved": "https://registry.npmjs.org/path-scurry/-/path-scurry-3.0.3.tgz",
+            "integrity": "sha512-Ie3c3F+7WJOUCr0r8V8uEunY5Sj4PGFDoBZvFw7JmHJs/+H5GZK+GsIM8tHMcZy7c27Zj+U1NOcVzqlC7tBJpg==",
             "license": "BlueOak-1.0.0",
             "dependencies": {
                 "lru-cache": "^11.0.0",
@@ -1617,6 +1620,12 @@
                 "node": ">=12.0.0"
             }
         },
+        "node_modules/protobufjs/node_modules/long": {
+            "version": "5.3.2",
+            "resolved": "https://registry.npmjs.org/long/-/long-5.3.2.tgz",
+            "integrity": "sha512-mNAgZ1GmyNhD7AuqnTG3/VQ26o760+ZYBPKjPvugO8+nLbYfX6TVpJPseBvopbdY+qpZ/lKUnmEc1LeZYS3QAA==",
+            "license": "Apache-2.0"
+        },
         "node_modules/readable-stream": {
             "version": "3.6.2",
             "resolved": "https://registry.npmjs.org/readable-stream/-/readable-stream-3.6.2.tgz",
@@ -1844,9 +1853,9 @@
             "license": "MIT"
         },
         "node_modules/string_decoder": {
-            "version": "1.3.0",
-            "resolved": "https://registry.npmjs.org/string_decoder/-/string_decoder-1.3.0.tgz",
-            "integrity": "sha512-hkRX8U1WjJFd8LsDJ2yQ/wWWxaopEsABU1XfkM8A+j0+85JAGppt16cr1Whg6KIbb4okU6Mql6BOj+uup/wKeA==",
+            "version": "1.4.0",
+            "resolved": "https://registry.npmjs.org/string_decoder/-/string_decoder-1.4.0.tgz",
+            "integrity": "sha512-r8azg21Y67ckRmeG0hHol5CeDXMs4ZFkFT6eXMO39hX7khvJcopBcYTCeWZ0rQXkMoPh8lVdbjmsOMGL8krxRQ==",
             "license": "MIT",
             "dependencies": {
                 "safe-buffer": "~5.2.0"
@@ -1912,12 +1921,6 @@
             "integrity": "sha512-PdHt7hHUJKxvTCgbKX9C1V/ftOcjJQgz8BZwNfV5c4B6dcGqlpelTbJ999jBGZ2jYiPAwcX5dP6oBwVlBlUbxw==",
             "license": "MIT"
         },
-        "node_modules/tarjan-graph": {
-            "version": "2.0.0",
-            "resolved": "https://registry.npmjs.org/tarjan-graph/-/tarjan-graph-2.0.0.tgz",
-            "integrity": "sha512-fDe57nO2Ukw2A/jHwVeiEgERGrGHukf3aHmR/YZ9BrveOtHVlFs289AnVeb1wD2aj9g01ZZ6f7VyMJ2QxI2NBQ==",
-            "license": "MIT"
-        },
         "node_modules/teeny-request": {
             "version": "10.1.4",
             "resolved": "https://registry.npmjs.org/teeny-request/-/teeny-request-10.1.4.tgz",
diff --git a/pkgs/by-name/da/dataform/package.nix b/pkgs/by-name/da/dataform/package.nix
index ea4da91b4887..832a9bca198c 100644
--- a/pkgs/by-name/da/dataform/package.nix
+++ b/pkgs/by-name/da/dataform/package.nix
@@ -13,7 +13,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "dataform";
-  version = "3.1.5";
+  version = "3.1.8";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ buildNpmPackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://registry.npmjs.org/@dataform/cli/-/cli-${finalAttrs.version}.tgz";
-    hash = "sha256-pebg1ckSUWyHGX7NVvCa0vZqqFVtbqsc3ZGjzbdu5mI=";
+    hash = "sha256-8jE6IDflPNWHYlbEX10JmtpQ5AaDBxglndOET3DhyQg=";
   };
 
   # Inject the locally committed lockfile into the extracted source
@@ -30,7 +30,7 @@ buildNpmPackage (finalAttrs: {
     cp ${./package-lock.json} package-lock.json
   '';
 
-  npmDepsHash = "sha256-3c2j3f/Zq1/BVRXKfSE035lVsFI9UoK9TaSCGz8eDVA=";
+  npmDepsHash = "sha256-BBp/z/8p7cSn6V1HEMqrjKFaTlBY4rKk/BFbFY8md54=";
 
   dontNpmBuild = true;
 
