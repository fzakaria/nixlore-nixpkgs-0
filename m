From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] electron-source.electron_38: 38.2.2 -> 38.4.0
Date: Sat, 25 Oct 2025 12:03:41 +0000
Message-ID: <455517.patch.e625f1b709a0@nixpkgs.nixlore.dev>
In-Reply-To: <455517@nixpkgs.nixlore.dev>
References: <455517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455517/commits/e625f1b709a0414f378224160132ee95d073c59a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v38.4.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v38.2.2...v38.4.0

(cherry picked from commit f8f356ad35b111a157214b72a4c87727e56aa4a7)
---
 pkgs/development/tools/electron/info.json | 36 +++++++++++------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 8a5fa2380914..9c91b2ad7be5 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2656,7 +2656,7 @@
         "version": "37.7.1"
     },
     "38": {
-        "chrome": "140.0.7339.133",
+        "chrome": "140.0.7339.240",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2665,15 +2665,15 @@
                     "version": "0-unstable-2025-07-29"
                 }
             },
-            "version": "140.0.7339.133"
+            "version": "140.0.7339.240"
         },
         "chromium_npm_hash": "sha256-R2gOpfPOUAmnsnUTIvzDPHuHNzL/b2fwlyyfTrywEcI=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-POp5cNxLJqEgGvTCpbZhurSnAmGrIg+LeKRG6iy626Y=",
+                    "hash": "sha256-lO84baZNQgchjmLnSUQ4y2Yi1MEH8d0omB612F4vCxM=",
                     "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "140.0.7339.133",
+                    "tag": "140.0.7339.240",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2712,10 +2712,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-OuBvNX/Nw/9Zg+xirSEo43eIiypBkZmw9DbJe6CFA6k=",
+                    "hash": "sha256-HKUJyRtN5I/xOKyTfP3bHTwZ6AmpbWVzfT4BR3t9SOQ=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v38.2.2"
+                    "tag": "v38.4.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2937,8 +2937,8 @@
             },
             "src/third_party/dawn": {
                 "args": {
-                    "hash": "sha256-gDtFhalOMFWR25XLVbYB/GE1lSQd1ClZ8h175qkC6PU=",
-                    "rev": "8550f9c1ff8859d25cc49bdfacef083cff2c5121",
+                    "hash": "sha256-ulw+gDGpUn8uWuNedlfQADwnSYYbPWpHN5Q+pJbwKGc=",
+                    "rev": "67be7fddacc4f4bcb21d0cf7bf8bb18752d8fb08",
                     "url": "https://dawn.googlesource.com/dawn.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3009,8 +3009,8 @@
             },
             "src/third_party/devtools-frontend/src": {
                 "args": {
-                    "hash": "sha256-tA+6iKBfJVrlT+1UH55vqa5JCONweZeD/zWfNHHD+Kw=",
-                    "rev": "5dbb6f71a9bd613c0403242c7c021652fbf155fd",
+                    "hash": "sha256-7YwrN+MizCnfcwDHWsYkZaTbN2qmCHcixX6KHhCPrXs=",
+                    "rev": "725edaaf06b966e670194d0376d50be0c25deb13",
                     "url": "https://chromium.googlesource.com/devtools/devtools-frontend"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3049,10 +3049,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-UiyMCw/ci9btcROpq6pJd5ur92hJzfRLjn6Bl2k7mcY=",
+                    "hash": "sha256-mguNvnynyvdqpk3JEgmKTI1vMRMeiD1jICsK6gqkvLQ=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v22.19.0"
+                    "tag": "v22.20.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3644,8 +3644,8 @@
             },
             "src/third_party/skia": {
                 "args": {
-                    "hash": "sha256-YiGzqaht1r8/dDz0C4fpKsPEIplm33dPce2UpLkYTZ0=",
-                    "rev": "1fdbea293a53b270e3f5e74c92cc6670d68412ff",
+                    "hash": "sha256-88ezOArtEdPJZACmgyjJ2Jf5biSlyoDYMJBZ7wwPt7Q=",
+                    "rev": "f3ff281f2330f2948888a9cc0ba921bbdc107da8",
                     "url": "https://skia.googlesource.com/skia.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3967,8 +3967,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-x8a8VYFrAZ0huj3WRlczrhg0quXx4cztz8nDs9ToWYg=",
-                    "rev": "fdb12b460f148895f6af2ff0e0d870ff8889f154",
+                    "hash": "sha256-/XuTD8ENQutrbBt5sJYHuG/87q00J2fACSBBkeEHTYs=",
+                    "rev": "b7ed978e41b4bac7802b206404d0e2f3d09f31ac",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3976,7 +3976,7 @@
         },
         "electron_yarn_hash": "1knhw3blk3bl2a8nl58ik272qj2q0cpqiih5gcsds1na3bbkbn2z",
         "modules": "139",
-        "node": "22.19.0",
-        "version": "38.2.2"
+        "node": "22.20.0",
+        "version": "38.4.0"
     }
 }
