From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] electron-source.electron_38: 38.4.0 -> 38.6.0
Date: Mon, 01 Dec 2025 13:43:00 +0000
Message-ID: <466816.patch.02a3a7e2833c@nixpkgs.nixlore.dev>
In-Reply-To: <466816@nixpkgs.nixlore.dev>
References: <466816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466816/commits/02a3a7e2833c53d3bcfc5c94b5cb9f00f5a649b4
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v38.6.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v38.4.0...v38.6.0

(cherry picked from commit ba3b5135830839808da6e4852fcab261840ab123)
---
 pkgs/development/tools/electron/info.json | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 9c91b2ad7be5..62353f839e45 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2656,7 +2656,7 @@
         "version": "37.7.1"
     },
     "38": {
-        "chrome": "140.0.7339.240",
+        "chrome": "140.0.7339.249",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2665,15 +2665,15 @@
                     "version": "0-unstable-2025-07-29"
                 }
             },
-            "version": "140.0.7339.240"
+            "version": "140.0.7339.249"
         },
         "chromium_npm_hash": "sha256-R2gOpfPOUAmnsnUTIvzDPHuHNzL/b2fwlyyfTrywEcI=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-lO84baZNQgchjmLnSUQ4y2Yi1MEH8d0omB612F4vCxM=",
+                    "hash": "sha256-ny2ZfcFpdt53+UbjZExBPpxZ/SJts/3DfxgFqbz4QfI=",
                     "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "140.0.7339.240",
+                    "tag": "140.0.7339.249",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2712,10 +2712,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-HKUJyRtN5I/xOKyTfP3bHTwZ6AmpbWVzfT4BR3t9SOQ=",
+                    "hash": "sha256-zrShSv6a2TCaMR90dfsN//PWsthHtz8m5awwNFur6hM=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v38.4.0"
+                    "tag": "v38.6.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3049,10 +3049,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-mguNvnynyvdqpk3JEgmKTI1vMRMeiD1jICsK6gqkvLQ=",
+                    "hash": "sha256-ZfbpeoBBCULqhNQxL78ikXG1OOZI/EQDgcTqgUYY0KY=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v22.20.0"
+                    "tag": "v22.21.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3976,7 +3976,7 @@
         },
         "electron_yarn_hash": "1knhw3blk3bl2a8nl58ik272qj2q0cpqiih5gcsds1na3bbkbn2z",
         "modules": "139",
-        "node": "22.20.0",
-        "version": "38.4.0"
+        "node": "22.21.1",
+        "version": "38.6.0"
     }
 }
