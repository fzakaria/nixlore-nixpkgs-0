From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] electron-source.electron_43: 43.1.0 -> 43.1.1
Date: Fri, 21 Aug 2026 14:45:25 +0000
Message-ID: <555084.patch.01daca139bc0@nixpkgs.nixlore.dev>
In-Reply-To: <555084@nixpkgs.nixlore.dev>
References: <555084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555084/commits/01daca139bc0fed1dfaaea282e65ddd7ed246c4d
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.1.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.1.0...v43.1.1

(cherry picked from commit 9392ebbc91e995b02e4ae247937d2e5184c21d9f)
---
 pkgs/development/tools/electron/info.json | 26 +++++++++++------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index bfccc0ef9ab3..e1fea8e4e42f 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -1414,7 +1414,7 @@
         "version": "42.7.0"
     },
     "43": {
-        "chrome": "150.0.7871.47",
+        "chrome": "150.0.7871.114",
         "chromium": {
             "deps": {
                 "gn": {
@@ -1423,15 +1423,15 @@
                     "version": "0-unstable-2026-05-27"
                 }
             },
-            "version": "150.0.7871.47"
+            "version": "150.0.7871.114"
         },
         "chromium_npm_hash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-LYI9szAqoiJLIu1CUJYRBLdvBrNafaOXQQiYdbp5PRY=",
+                    "hash": "sha256-cv8hKDZOAzReQB4JEh8mjjFW9djHXxNbFIRdzkDdYnU=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "150.0.7871.47",
+                    "tag": "150.0.7871.114",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -1478,10 +1478,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-HgGRcv5ixKQOQrblfgg0VZ3xTPqxvMV1m6PpK3qxMcI=",
+                    "hash": "sha256-S8fZ19JV2l1RhTXlaBtmPCdRRh7Mf9FEMmWpXzm9fIE=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.1.0"
+                    "tag": "v43.1.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1511,8 +1511,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-8iuHtNgHumlMXeXj2k0ZPcvnTeJ00di298+789OjScs=",
-                    "rev": "bbf3d8a4755268f016087be2f56099fa5a5f3f6e",
+                    "hash": "sha256-7X8FSWCA+BpAXbUPvjPyiGagmVXsadRGAY5haAEzRL8=",
+                    "rev": "8d3c5a8caebd836b99fa32062951a401910eba33",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -1783,8 +1783,8 @@
             },
             "src/third_party/devtools-frontend/src": {
                 "args": {
-                    "hash": "sha256-VBXch2YwnKm+lMcZ5L0SlW+vAYeaSwgZvcOhg1TE5/A=",
-                    "rev": "1d67dc0dafa344bbd6ca75c124e2d6d9d53074d8",
+                    "hash": "sha256-kbGcNwpdmqFTIAe/OU3Y1C13ZEHz5OP+QDAExg6tw2g=",
+                    "rev": "ec97cf3bbeea2cb623fbf97c4e3f22f5acb4d568",
                     "url": "https://chromium.googlesource.com/devtools/devtools-frontend"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2789,8 +2789,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-x3rCWvC3hEjyJq6PNThhZEp4oRF9Y1JJEPnZTqVNVrY=",
-                    "rev": "968f19a8970f8d91702d86f0ec1522f3909781b7",
+                    "hash": "sha256-gjuH2HQAC0poQileS8JLusocBDoShuaQ9pbaAXmFj4g=",
+                    "rev": "ce0af5c0d181678bcda077c68d4beaec2854ad16",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2841,6 +2841,6 @@
         },
         "modules": "148",
         "node": "24.18.0",
-        "version": "43.1.0"
+        "version": "43.1.1"
     }
 }
