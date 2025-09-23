From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] electron-source.electron_37: 37.4.0 -> 37.5.1
Date: Tue, 23 Sep 2025 11:31:14 +0000
Message-ID: <445516.patch.577f8b21ef9a@nixpkgs.nixlore.dev>
In-Reply-To: <445516@nixpkgs.nixlore.dev>
References: <445516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445516/commits/577f8b21ef9a832abe07ba4ced50378a78d0ff10
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v37.5.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v37.4.0...v37.5.1

(cherry picked from commit 97149bcce18173cf77f5aa6bd34f4c40cddac3ba)
---
 pkgs/development/tools/electron/info.json | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 3c2480289cfb..03cb009b8012 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2632,7 +2632,7 @@
         "version": "36.9.1"
     },
     "37": {
-        "chrome": "138.0.7204.243",
+        "chrome": "138.0.7204.251",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2641,15 +2641,15 @@
                     "version": "0-unstable-2025-05-21"
                 }
             },
-            "version": "138.0.7204.243"
+            "version": "138.0.7204.251"
         },
         "chromium_npm_hash": "sha256-8d5VTHutv51libabhxv7SqPRcHfhVmGDSOvTSv013rE=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-PJgyOygSYqGfKSwyDFaCfjAgcLmlWRx6foOmde/6SUw=",
+                    "hash": "sha256-hzgDUuflap7gg60jjHO1n8RCFp4QzpRY5ZttCx0wIYA=",
                     "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "138.0.7204.243",
+                    "tag": "138.0.7204.251",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2688,10 +2688,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-+11/nuTJYMca/ERiY+twP3kDo+NtCm0uWYpCIyS45mE=",
+                    "hash": "sha256-lE8WyIAjLQqZZyuIHPgA217lqCFUEh0mzPhvzOzQ39c=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v37.4.0"
+                    "tag": "v37.5.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3025,10 +3025,10 @@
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
@@ -3960,8 +3960,8 @@
         },
         "electron_yarn_hash": "1lqvsfr1w32n4as7g7ms49jjdfw7sl1fyvg2640cpdgjs4dd96ky",
         "modules": "136",
-        "node": "22.18.0",
-        "version": "37.4.0"
+        "node": "22.19.0",
+        "version": "37.5.1"
     },
     "38": {
         "chrome": "140.0.7339.41",
