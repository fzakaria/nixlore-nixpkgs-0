From: "0x4bs3nt" <hi@4bs3nt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electron_44, electron_44-bin, electron-chromedriver_44: 44.9.3 -> 44.10.0
Date: Fri, 30 Oct 2026 12:23:03 +0000
Message-ID: <580957.patch.5ddd8dd71b47@nixpkgs.nixlore.dev>
In-Reply-To: <580957@nixpkgs.nixlore.dev>
References: <580957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580957/commits/5ddd8dd71b4727862a4f9ee18a41930c528e9f18
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update source, binary, and chromedriver metadata using the Electron
update scripts. This also updates Chromium to 152.0.7977.169 and
Node.js to 24.22.1.

Changelog: https://github.com/electron/electron/releases/tag/v44.10.0
Diff: https://github.com/electron/electron/compare/v44.9.3...v44.10.0

Validated on x86_64-linux: all 32 affected packages built with
nixpkgs-review. T3code desktop startup, backend connection, and
integrated terminal were tested successfully.
---
 .../tools/electron/binary/info.json           | 10 ++++----
 .../tools/electron/chromedriver/info.json     | 10 ++++----
 pkgs/development/tools/electron/info.json     | 24 +++++++++----------
 3 files changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/tools/electron/binary/info.json b/pkgs/development/tools/electron/binary/info.json
index 175f45209a93..55b7b6f46ffd 100644
--- a/pkgs/development/tools/electron/binary/info.json
+++ b/pkgs/development/tools/electron/binary/info.json
@@ -51,12 +51,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "4af51382278d00291dfcda265eddd9bab6e98cebb09f46aadc8438bf606de162",
-            "aarch64-linux": "8e70d53d920d84db869023280e5a1fbda82ecc58fea4443748e58309a3c80238",
-            "headers": "0q32b3nnz6m4a58fbgrqb5riqz9kg1d58hkhfhq5nfs2fs2y9x13",
-            "x86_64-linux": "6e7fd2d450d442507b846ace4ae6e2bd17e1b1653e86a033b5231abfc23e6df4"
+            "aarch64-darwin": "8e9f6041d3aa62229332b033d0390fd213a9b10cd078163f3f5fe988ee91baf7",
+            "aarch64-linux": "558ae899d98b70236325d81da44bb6b2c988dd9a7bd16be17cea25f06e56cc14",
+            "headers": "19cg3cylsy9zr6kjcqchwf3625fyrk95b305wpf8w4jibmd6b3jc",
+            "x86_64-linux": "62df9375ef035f2835a18cd7f9bff1959a185da22f2ecba1daa37cd9caee1dc5"
         },
-        "version": "44.9.3"
+        "version": "44.10.0"
     },
     "45": {
         "hashes": {
diff --git a/pkgs/development/tools/electron/chromedriver/info.json b/pkgs/development/tools/electron/chromedriver/info.json
index dccd62c08015..809799d9b8e8 100644
--- a/pkgs/development/tools/electron/chromedriver/info.json
+++ b/pkgs/development/tools/electron/chromedriver/info.json
@@ -51,12 +51,12 @@
     },
     "44": {
         "hashes": {
-            "aarch64-darwin": "8777821e0f4d7a39efabfaedd67a2ac6167e9127b5d63ae8b497795716e8891f",
-            "aarch64-linux": "46e021041db497176ab792e4d214c92637ee44086b76e6b453a04fff28feffd5",
-            "headers": "0q32b3nnz6m4a58fbgrqb5riqz9kg1d58hkhfhq5nfs2fs2y9x13",
-            "x86_64-linux": "3bc92381261d31254d3921a15015bde389ce65c8a1c475d7f2dcad524e13e1b0"
+            "aarch64-darwin": "85c5673791346460e184bda3f677d094fedf65622ddd41cca047b71e8439a86a",
+            "aarch64-linux": "f4fc49393e55d5cdea4a50b66da5814ec2db056e0a6851e618ea2ffec3f68a6b",
+            "headers": "19cg3cylsy9zr6kjcqchwf3625fyrk95b305wpf8w4jibmd6b3jc",
+            "x86_64-linux": "89405ecd042b42c833b6600144f3e04b34c607a4e14f8a0211e30898a9eae569"
         },
-        "version": "44.9.3"
+        "version": "44.10.0"
     },
     "45": {
         "hashes": {
diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 356c30eac57d..69cf9bc5a4c4 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1447,7 +1447,7 @@
         "version": "43.8.3"
     },
     "44": {
-        "chrome": "152.0.7977.167",
+        "chrome": "152.0.7977.169",
         "chromium": {
             "deps": {
                 "gn": {
@@ -1456,15 +1456,15 @@
                     "version": "0-unstable-2026-07-23"
                 }
             },
-            "version": "152.0.7977.167"
+            "version": "152.0.7977.169"
         },
         "chromium_npm_hash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-DzIhUc7a9USmm8MCUgkDcLtb5GRs7eKzT4FlsZADmJU=",
+                    "hash": "sha256-7xHMDW7T9U1mxXzulkreT+nnYa/S6oR0DUCWWXd0iKE=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "152.0.7977.167",
+                    "tag": "152.0.7977.169",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -1511,10 +1511,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-9FaI//rjfeUeVlcqTITMiHb4Cuk7npzEggrhoJhYTrs=",
+                    "hash": "sha256-bc8yW5+XhIlfY4vtpf+4ZcJ8NdWr+zsflZk6sFdgJcA=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v44.9.3"
+                    "tag": "v44.10.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1864,10 +1864,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-055FP6A2CjODxhrh2R4csRsiTNOIsxnuC9zWjTP9U34=",
+                    "hash": "sha256-I+ArwuoobibS6JxQ1tTP63B8e7yrv6xqp+R+GXs7NOE=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.22.0"
+                    "tag": "v24.22.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2846,8 +2846,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-cv8pAZxlSuLLCQEfVc7+/mkco8PZQqS/smSpa8VAsMo=",
-                    "rev": "a11d960c1c22c067ff898ceb4a8e4e0687014d41",
+                    "hash": "sha256-H/77UeEg1VixvGec7uh2UZdThePcrrZP7t0cjz7cLO0=",
+                    "rev": "e51a6bf02e52f3dec9fee502db2594c0f5f51b37",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2923,8 +2923,8 @@
             }
         },
         "modules": "149",
-        "node": "24.22.0",
-        "version": "44.9.3"
+        "node": "24.22.1",
+        "version": "44.10.0"
     },
     "45": {
         "chrome": "156.0.8078.75",
