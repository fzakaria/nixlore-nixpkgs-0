From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] electron-source.electron_38: 38.0.0 -> 38.1.2
Date: Tue, 23 Sep 2025 11:31:15 +0000
Message-ID: <445516.patch.cfbf2909f3fb@nixpkgs.nixlore.dev>
In-Reply-To: <445516@nixpkgs.nixlore.dev>
References: <445516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445516/commits/cfbf2909f3fb32c0e3ff6a014f2148603c1fe4c7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v38.1.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v38.0.0...v38.1.2

(cherry picked from commit b5c8484b585cf4df2542f87704f11ffcfdf56022)
---
 pkgs/development/tools/electron/info.json | 32 +++++++++++------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 03cb009b8012..25ca743da8c5 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -3964,7 +3964,7 @@
         "version": "37.5.1"
     },
     "38": {
-        "chrome": "140.0.7339.41",
+        "chrome": "140.0.7339.133",
         "chromium": {
             "deps": {
                 "gn": {
@@ -3973,15 +3973,15 @@
                     "version": "0-unstable-2025-07-29"
                 }
             },
-            "version": "140.0.7339.41"
+            "version": "140.0.7339.133"
         },
         "chromium_npm_hash": "sha256-R2gOpfPOUAmnsnUTIvzDPHuHNzL/b2fwlyyfTrywEcI=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-EaMLTKuMncOv78HreVmYWbNXFj5j+41QqqjfI6V85eI=",
+                    "hash": "sha256-POp5cNxLJqEgGvTCpbZhurSnAmGrIg+LeKRG6iy626Y=",
                     "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "140.0.7339.41",
+                    "tag": "140.0.7339.133",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4020,10 +4020,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-VshU9PkrQ42q29Zj+YD/Un2tA1x97Z6XXvZwaOufLzg=",
+                    "hash": "sha256-xeRBL6x0kzPTjzCk9eR7aDFJcdZtKgxAZN7SSCPbRJQ=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v38.0.0"
+                    "tag": "v38.1.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4053,8 +4053,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-lexJRf3EZexLgSuk8ziA+OUW+jTYlkXUPKHU/E6aUcY=",
-                    "rev": "cbc4153da8d5796b0fbb3cf288e97bee19436191",
+                    "hash": "sha256-GxWTdzSf7/9WIqrECdAEkibXve/ZpKpxJcNS+KnfNc0=",
+                    "rev": "a8c8a6febe630c6239a5e207530e9fac651ae373",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4317,8 +4317,8 @@
             },
             "src/third_party/devtools-frontend/src": {
                 "args": {
-                    "hash": "sha256-8G9OCH5xapLf83bXrKwygCrzwF8C9H2NfnIrDbL+uCc=",
-                    "rev": "ab96665ae2cfcc054e0243461cfcb56bb016f71a",
+                    "hash": "sha256-tA+6iKBfJVrlT+1UH55vqa5JCONweZeD/zWfNHHD+Kw=",
+                    "rev": "5dbb6f71a9bd613c0403242c7c021652fbf155fd",
                     "url": "https://chromium.googlesource.com/devtools/devtools-frontend"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4357,10 +4357,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-BspT1cIpjL7P5HlpqGlhmvLADae5XzVyyHAg/g9RISA=",
+                    "hash": "sha256-UiyMCw/ci9btcROpq6pJd5ur92hJzfRLjn6Bl2k7mcY=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v22.18.0"
+                    "tag": "v22.19.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -5227,8 +5227,8 @@
             },
             "src/third_party/webrtc": {
                 "args": {
-                    "hash": "sha256-kcK1kJdPCkXbEFuS+b6wKUBaKLXmkAEwVKp4/YWDv8s=",
-                    "rev": "847fe7905954f3ae883de2936415ff567aa9039b",
+                    "hash": "sha256-/3V/V0IrhOKcMAgs/C1qraqq+1pfopW8HKvGRmqLE0Q=",
+                    "rev": "36ea4535a500ac137dbf1f577ce40dc1aaa774ef",
                     "url": "https://webrtc.googlesource.com/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5284,7 +5284,7 @@
         },
         "electron_yarn_hash": "0iqvdzggcb35yiarmd1n72sdkzy482qzj385286vnwanc93hls6s",
         "modules": "139",
-        "node": "22.18.0",
-        "version": "38.0.0"
+        "node": "22.19.0",
+        "version": "38.1.2"
     }
 }
