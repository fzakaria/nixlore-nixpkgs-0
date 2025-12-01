From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] electron-source.electron_39: 39.1.2 -> 39.2.0
Date: Mon, 01 Dec 2025 13:44:24 +0000
Message-ID: <466816.patch.e137ef16aaee@nixpkgs.nixlore.dev>
In-Reply-To: <466816@nixpkgs.nixlore.dev>
References: <466816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466816/commits/e137ef16aaee1c115dbad382a5d073b3a28a87a8
X-GitHub-Login: shamil2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v39.2.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v39.1.2...v39.2.0

(cherry picked from commit 79036239454d4e50396890c201efd6c73e7cda86)
---
 pkgs/development/tools/electron/info.json | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 07092c598903..737dd3bc8999 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -3980,7 +3980,7 @@
         "version": "38.7.0"
     },
     "39": {
-        "chrome": "142.0.7444.134",
+        "chrome": "142.0.7444.162",
         "chromium": {
             "deps": {
                 "gn": {
@@ -3989,15 +3989,15 @@
                     "version": "0-unstable-2025-09-18"
                 }
             },
-            "version": "142.0.7444.134"
+            "version": "142.0.7444.162"
         },
         "chromium_npm_hash": "sha256-i1eQ4YlrWSgY522OlFtGDDPmxE2zd1hDM03AzR8RafE=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-h0T8M4/UjMFCLTf0HH5M2uaFtmCDhYzjFsCzu1O1aEU=",
+                    "hash": "sha256-CiOE22Kxdqovk+/vV2UJWo013DFRFGhEeUVsrKuOixE=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "142.0.7444.134",
+                    "tag": "142.0.7444.162",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4036,10 +4036,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-mAAUslBt5xfVpAJ0pFIt0lPpKDYu2Xc2aWsaTlqN+6k=",
+                    "hash": "sha256-uQHUCB+BLguP7GjP+iws5gowFpwYKHa/lIqxCVFM76g=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v39.1.2"
+                    "tag": "v39.2.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4069,8 +4069,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-FWPyOxpsXvFtOD6OJ950NQUBcpVIeYvjuAKaqnER6A0=",
-                    "rev": "e5b338502c7c65bd38d4695bc557938ca4cc3aa7",
+                    "hash": "sha256-PM7msE9678QFyr7qp47Bc0vTntsSCeB/cirg9ME6TZk=",
+                    "rev": "7b27cb13556246035dfc7b308702b1b20710df47",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5315,8 +5315,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-SL9YaplMFA1Ez11bIzAfl/F5qQob/PvCP1uknP1LiLs=",
-                    "rev": "4427aa4a9c14d3d542866c0ed2ae8a8554cfd68d",
+                    "hash": "sha256-otYRT8scmJ9boG2PKXRacL0C5FFwOVctKK/Dh7WG0tU=",
+                    "rev": "9210361d0a26fa4afefad8c5e60c85e59c5e2c8e",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5325,6 +5325,6 @@
         "electron_yarn_hash": "19mpwfjb85d9kw1awiymj47h06rjk6vxqcgfajh612cgwkbz4m6f",
         "modules": "140",
         "node": "22.21.1",
-        "version": "39.1.2"
+        "version": "39.2.0"
     }
 }
