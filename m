From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] electron-source.electron_37: 37.3.1 -> 37.4.0
Date: Fri, 29 Aug 2025 08:59:53 +0000
Message-ID: <438179.patch.43984c7e920d@nixpkgs.nixlore.dev>
In-Reply-To: <438179@nixpkgs.nixlore.dev>
References: <438179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438179/commits/43984c7e920d74031ab28059ee0b1f623101fcfb
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v37.4.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v37.3.1...v37.4.0
---
 pkgs/development/tools/electron/info.json | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 1c35ab67aee3..f31093b339a7 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2632,7 +2632,7 @@
         "version": "36.8.1"
     },
     "37": {
-        "chrome": "138.0.7204.235",
+        "chrome": "138.0.7204.243",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2641,15 +2641,15 @@
                     "version": "0-unstable-2025-05-21"
                 }
             },
-            "version": "138.0.7204.235"
+            "version": "138.0.7204.243"
         },
         "chromium_npm_hash": "sha256-8d5VTHutv51libabhxv7SqPRcHfhVmGDSOvTSv013rE=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-S3uarVWXVgo0xqWoLdbv/oe+iYdHUBZk1W4lhzQmI/I=",
+                    "hash": "sha256-PJgyOygSYqGfKSwyDFaCfjAgcLmlWRx6foOmde/6SUw=",
                     "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "138.0.7204.235",
+                    "tag": "138.0.7204.243",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2688,10 +2688,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-NkNq6jKC8NHi/PAV8zru5WCCZFO7XLMwishzURfP2mc=",
+                    "hash": "sha256-+11/nuTJYMca/ERiY+twP3kDo+NtCm0uWYpCIyS45mE=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v37.3.1"
+                    "tag": "v37.4.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3951,8 +3951,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-PBD43Kfv81iewn60pfpIQBqHVd8j+tcR+VHn35YwdNc=",
-                    "rev": "82ea130494ea43ed0e1bba1ccf97e5db06668ba1",
+                    "hash": "sha256-ZXqb08iYgh98JiiD3G9zufbhTMPnsJFtJxwuYBmx4Pg=",
+                    "rev": "6e44441230795a613ddabb3b7e8a082c114a607e",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3961,6 +3961,6 @@
         "electron_yarn_hash": "1lqvsfr1w32n4as7g7ms49jjdfw7sl1fyvg2640cpdgjs4dd96ky",
         "modules": "136",
         "node": "22.18.0",
-        "version": "37.3.1"
+        "version": "37.4.0"
     }
 }
