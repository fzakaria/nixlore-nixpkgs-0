From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] electron-source.electron_44: 44.9.3 -> 44.10.1
Date: Wed, 11 Nov 2026 09:15:25 +0000
Message-ID: <586630.patch.beed04316cbc@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/beed04316cbc329fd7d787e9c55b6e9441e7a290
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.10.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.9.3...v44.10.1

(cherry picked from commit 0e7be09667183afd040ffeda43b4c6a4771f5ad3)
---
 pkgs/development/tools/electron/info.json | 24 +++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 5abfe02292e3..b0573430afa0 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1447,7 +1447,7 @@
         "version": "43.8.6"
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
+                    "hash": "sha256-1EAVio/DTggBz63R/uhFTRxNi+eURSpGvnX2WuemBno=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v44.9.3"
+                    "tag": "v44.10.1"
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
@@ -2923,7 +2923,7 @@
             }
         },
         "modules": "149",
-        "node": "24.22.0",
-        "version": "44.9.3"
+        "node": "24.22.1",
+        "version": "44.10.1"
     }
 }
