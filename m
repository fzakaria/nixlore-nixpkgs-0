From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] electron-source.electron_40: 40.6.1 -> 40.8.2
Date: Sat, 14 Mar 2026 22:01:27 +0000
Message-ID: <499929.patch.5efe0b0cefb0@nixpkgs.nixlore.dev>
In-Reply-To: <499929@nixpkgs.nixlore.dev>
References: <499929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499929/commits/5efe0b0cefb0d9b51a9c748a479db76f42e1f729
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v40.8.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v40.6.1...v40.8.2

(cherry picked from commit 7aad19486744e24202d66102e4c2de67327e6772)
---
 pkgs/development/tools/electron/info.json | 36 +++++++++++------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index c6b0a6f211f6..b710157f98ff 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -4004,7 +4004,7 @@
         "version": "39.8.2"
     },
     "40": {
-        "chrome": "144.0.7559.220",
+        "chrome": "144.0.7559.236",
         "chromium": {
             "deps": {
                 "gn": {
@@ -4013,15 +4013,15 @@
                     "version": "0-unstable-2025-12-01"
                 }
             },
-            "version": "144.0.7559.220"
+            "version": "144.0.7559.236"
         },
         "chromium_npm_hash": "sha256-13sgV/5BD7QvDLBAEmoLN5vongw+S5v5znvZcctxhWc=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-xhpHN17f2QmdgE9e7IQrjTmzhAjlnByQkWuuwwVOv4Y=",
+                    "hash": "sha256-Kf7BLOb0w8K3nDez7Q3gMWRc9bexBRY/vBSzSDOXt/Y=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "144.0.7559.220",
+                    "tag": "144.0.7559.236",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4060,10 +4060,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-CSkADthZGvO9akWZLwZinLtXhn9n2IIqlO+Z9mwMz/M=",
+                    "hash": "sha256-ft8q4spa4DiNH+rinT83KZHENA1gFHA0L8fLq+uO2MY=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v40.6.1"
+                    "tag": "v40.8.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4093,8 +4093,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-JOIeH+nMIS6BqS+8LKzRKHFiyZd8Stbybx6a08dixEE=",
-                    "rev": "a96fca8d5ee2ca61e8de419e38cd577579281c9e",
+                    "hash": "sha256-7huvYFE/HG2/iojEhn4VfOSdaMNHDOR9NUmjK25QpXQ=",
+                    "rev": "a4490148bd3d1b0cb235d9978a52878bd626280f",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4285,8 +4285,8 @@
             },
             "src/third_party/dawn": {
                 "args": {
-                    "hash": "sha256-MsUmRx5fQYWbkPJ/JvaoT//qjPYy5xxZXIa3t5LDxSY=",
-                    "rev": "9e0e116de6735ab113349675d31a23c121254fe0",
+                    "hash": "sha256-S2TPH0CvdK6XEqWRiGqO8dTZA39clhls0I9CRQ6quao=",
+                    "rev": "67bcc781bd5f9f8275a4fc954ddd0e8418ed3f1d",
                     "url": "https://dawn.googlesource.com/dawn.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4397,10 +4397,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-Xy0hxw1F8I0q60RJAJ4YlXwxl7t3PnMVOQM8dP3gka0=",
+                    "hash": "sha256-UvFXQgkp60pQ6K0/ifXq1BX1HzFHCXrseascaQ7rmW0=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.13.1"
+                    "tag": "v24.14.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -5016,8 +5016,8 @@
             },
             "src/third_party/skia": {
                 "args": {
-                    "hash": "sha256-0LiFK/8873gei70iVhNGRlcFeGIp7tjDEfxTBz1LYv8=",
-                    "rev": "ee20d565acb08dece4a32e3f209cdd41119015ca",
+                    "hash": "sha256-P3N+o4GthUON9MHQiGfxGj75FiCyxsXdkAfIM9VzM7I=",
+                    "rev": "2708a1b1540e59b8e3407405b0c991a5c7b69523",
                     "url": "https://skia.googlesource.com/skia.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5339,8 +5339,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-KfnEtvzb7S6aMxj+5fiES/+jvAwfOTi4pQ48tbK7ObA=",
-                    "rev": "3d1baf826e1286e35d04e9991ba0a669e26d25a3",
+                    "hash": "sha256-gicbPpfK6UnVwwT56JnAI/d0bgtM9JRBD2fpndtxxgQ=",
+                    "rev": "1860699f5321db4b18b169b415a575106e9cb3f3",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -5348,7 +5348,7 @@
         },
         "electron_yarn_hash": "sha256-+7UFFBC4awv3Eg7aB5fKgIysAA2QIpds7s7xN2DuoP8=",
         "modules": "143",
-        "node": "24.13.1",
-        "version": "40.6.1"
+        "node": "24.14.0",
+        "version": "40.8.2"
     }
 }
