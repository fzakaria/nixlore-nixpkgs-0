From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] electron-source.electron_39: 39.2.0 -> 39.2.3
Date: Tue, 18 Nov 2025 09:51:31 +0000
Message-ID: <462845.patch.7c95a3011514@nixpkgs.nixlore.dev>
In-Reply-To: <462845@nixpkgs.nixlore.dev>
References: <462845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462845/commits/7c95a3011514861358fce385fa18ae65d4f6562b
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v39.2.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v39.2.0...v39.2.3

(cherry picked from commit 16f1f43baab3b05db8f0d97d0883ac40f170ac69)
---
 pkgs/development/tools/electron/info.json | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 737dd3bc8999..49b59d515782 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -3980,7 +3980,7 @@
         "version": "38.7.0"
     },
     "39": {
-        "chrome": "142.0.7444.162",
+        "chrome": "142.0.7444.175",
         "chromium": {
             "deps": {
                 "gn": {
@@ -3989,15 +3989,15 @@
                     "version": "0-unstable-2025-09-18"
                 }
             },
-            "version": "142.0.7444.162"
+            "version": "142.0.7444.175"
         },
         "chromium_npm_hash": "sha256-i1eQ4YlrWSgY522OlFtGDDPmxE2zd1hDM03AzR8RafE=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-CiOE22Kxdqovk+/vV2UJWo013DFRFGhEeUVsrKuOixE=",
+                    "hash": "sha256-nRZWCvoGYS4gxoJidkKGqTMGUuFfXfhIrHc3j/xRlaI=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "142.0.7444.162",
+                    "tag": "142.0.7444.175",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4036,10 +4036,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-uQHUCB+BLguP7GjP+iws5gowFpwYKHa/lIqxCVFM76g=",
+                    "hash": "sha256-Zvu8Puh7j/u84cigKtfhOjBcxIYKJAv1mmbmIFRwdNY=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v39.2.0"
+                    "tag": "v39.2.3"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -5315,8 +5315,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-otYRT8scmJ9boG2PKXRacL0C5FFwOVctKK/Dh7WG0tU=",
-                    "rev": "9210361d0a26fa4afefad8c5e60c85e59c5e2c8e",
+                    "hash": "sha256-jECAfgeAgdkhbI/8BgT9TakR9Ylha2zPznjZzibPQbE=",
+                    "rev": "baea8d627b70725fb777ebc1074f8ec4110ef6cb",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5325,6 +5325,6 @@
         "electron_yarn_hash": "19mpwfjb85d9kw1awiymj47h06rjk6vxqcgfajh612cgwkbz4m6f",
         "modules": "140",
         "node": "22.21.1",
-        "version": "39.2.0"
+        "version": "39.2.3"
     }
 }
