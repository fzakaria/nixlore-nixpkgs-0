From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] electron-source.electron_39: 39.1.1 -> 39.1.2
Date: Mon, 01 Dec 2025 13:44:19 +0000
Message-ID: <466816.patch.ee05f2b7f9d7@nixpkgs.nixlore.dev>
In-Reply-To: <466816@nixpkgs.nixlore.dev>
References: <466816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466816/commits/ee05f2b7f9d703ef7a4eb101405011176d24a5ad
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v39.1.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v39.1.1...v39.1.2

(cherry picked from commit 6d725e9029cdbb22b595d359d6d60d00b32dc401)
---
 pkgs/development/tools/electron/info.json | 28 +++++++++++------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 37a66340ab34..07092c598903 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -3980,7 +3980,7 @@
         "version": "38.7.0"
     },
     "39": {
-        "chrome": "142.0.7444.59",
+        "chrome": "142.0.7444.134",
         "chromium": {
             "deps": {
                 "gn": {
@@ -3989,15 +3989,15 @@
                     "version": "0-unstable-2025-09-18"
                 }
             },
-            "version": "142.0.7444.59"
+            "version": "142.0.7444.134"
         },
         "chromium_npm_hash": "sha256-i1eQ4YlrWSgY522OlFtGDDPmxE2zd1hDM03AzR8RafE=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-E2nxJzxjFu3pBeBptqBHNnguiBeI4tg76uLNOzitM+U=",
-                    "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "142.0.7444.59",
+                    "hash": "sha256-h0T8M4/UjMFCLTf0HH5M2uaFtmCDhYzjFsCzu1O1aEU=",
+                    "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
+                    "tag": "142.0.7444.134",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4036,10 +4036,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-1unNLuIek76p05+Jz/oKmc4/rUtAU6W37I7SnTV3UnE=",
+                    "hash": "sha256-mAAUslBt5xfVpAJ0pFIt0lPpKDYu2Xc2aWsaTlqN+6k=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v39.1.1"
+                    "tag": "v39.1.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4261,8 +4261,8 @@
             },
             "src/third_party/dawn": {
                 "args": {
-                    "hash": "sha256-loKRLJfTxBxlTbPVWZqGdx0DyPvEopbs2zIf4gaxoLo=",
-                    "rev": "cee9cb0d67e749bf42f5e90cb3b8a6f525dbb920",
+                    "hash": "sha256-BFJsVt7hkSyyPQiX7QCN7Fu6CgTF/2xwAQbWCkJVq6M=",
+                    "rev": "95f9c2b375395cc82941babdf1e9f0cf60a32831",
                     "url": "https://dawn.googlesource.com/dawn.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4333,8 +4333,8 @@
             },
             "src/third_party/devtools-frontend/src": {
                 "args": {
-                    "hash": "sha256-bUJuFEDqgUFdMfmMyroX4s2ky/2n37PsTWaV+iQHCJg=",
-                    "rev": "38cfe98a56a034da33ee62a5f1ea235fe47f58a7",
+                    "hash": "sha256-qiucde85rKA7TefveIa++sOF+MzT56pe8pHUUCj9Zeo=",
+                    "rev": "f063edc91e3610a60fb9d486ae8694f2a11fcd17",
                     "url": "https://chromium.googlesource.com/devtools/devtools-frontend"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5315,8 +5315,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-ovlKdiBYD9RAjA1XI0PLp/pt25LAvm3fn5AqWlJQfgs=",
-                    "rev": "bb294624702efbb17691b642333f06bf5108e600",
+                    "hash": "sha256-SL9YaplMFA1Ez11bIzAfl/F5qQob/PvCP1uknP1LiLs=",
+                    "rev": "4427aa4a9c14d3d542866c0ed2ae8a8554cfd68d",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5325,6 +5325,6 @@
         "electron_yarn_hash": "19mpwfjb85d9kw1awiymj47h06rjk6vxqcgfajh612cgwkbz4m6f",
         "modules": "140",
         "node": "22.21.1",
-        "version": "39.1.1"
+        "version": "39.1.2"
     }
 }
