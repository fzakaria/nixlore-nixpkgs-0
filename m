From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] electron-source.electron_45: 45.2.1 -> 45.2.3
Date: Sun, 01 Nov 2026 02:14:27 +0000
Message-ID: <581617.patch.c79c3560952d@nixpkgs.nixlore.dev>
In-Reply-To: <581617@nixpkgs.nixlore.dev>
References: <581617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581617/commits/c79c3560952d47a411917dac6bf7f483378d19db
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.2.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.2.1...v45.2.3

(cherry picked from commit 278d75ab724fee89714ca90185f62895421d2c32)
---
 pkgs/development/tools/electron/info.json | 36 +++++++++++------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 114d322ea5fc..554a08fc4af2 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2927,7 +2927,7 @@
         "version": "44.10.2"
     },
     "45": {
-        "chrome": "156.0.8078.75",
+        "chrome": "156.0.8078.80",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2936,15 +2936,15 @@
                     "version": "0-unstable-2026-09-28"
                 }
             },
-            "version": "156.0.8078.75"
+            "version": "156.0.8078.80"
         },
         "chromium_npm_hash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-AUKui8GTOg55n5I04hlUVhmZ5tPI9/vxZtbpMV4gwwQ=",
+                    "hash": "sha256-tUBZN2SxfVCd5tEy14nNnP706sXPy549JnR51fOag/w=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "156.0.8078.75",
+                    "tag": "156.0.8078.80",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2991,10 +2991,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-LtkdcJHfHvqVVy73bbY13E+yOKuFe3Blzkcyj7e1M6c=",
+                    "hash": "sha256-jKfhexudq6gXViHqmvCH/N6VRgyJ4dXkppKbk5Ifggs=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v45.2.1"
+                    "tag": "v45.2.3"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3216,8 +3216,8 @@
             },
             "src/third_party/dawn": {
                 "args": {
-                    "hash": "sha256-tGTlSLvoPswtjxoUp+ZOUdxnFsselUp1JhTxNYbWYz4=",
-                    "rev": "0caf3649477f7c3ffbd4b1ca4764a81b469b1582",
+                    "hash": "sha256-dqhsoLcd9v5DEXxUll1c5/cNQMbk/EXhM5fR7T/ch3E=",
+                    "rev": "8114a24a35eed1db88d1d897e8bd193a8c334712",
                     "url": "https://dawn.googlesource.com/dawn.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3344,10 +3344,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-I+ArwuoobibS6JxQ1tTP63B8e7yrv6xqp+R+GXs7NOE=",
+                    "hash": "sha256-eopWsv1cZaBYFFcj5wwYiZKBhzqyHquwC4sd5MDz9WY=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.22.1"
+                    "tag": "v24.22.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3890,8 +3890,8 @@
             },
             "src/third_party/pdfium": {
                 "args": {
-                    "hash": "sha256-dpAHjIkcg1fa0sgiopvNuEDgYrh4Z00sQu66nnFk+m0=",
-                    "rev": "fa4d5f8fbd89ea07273529daf9fd24fe1c7f6b9a",
+                    "hash": "sha256-DdoMSaiwAb+nyq1Wppyv24S1ooR2XBDl6ydfD4O0t/U=",
+                    "rev": "c97f02a3519c99d5969514970fd8186318cdb2b0",
                     "url": "https://pdfium.googlesource.com/pdfium.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4002,8 +4002,8 @@
             },
             "src/third_party/skia": {
                 "args": {
-                    "hash": "sha256-f7p89qrPgd3/OxxbIfR9TuUn4Zr8q+U1j2XOxRj1RVE=",
-                    "rev": "a65b5cc03a5131808aec172085b7074fc66625b9",
+                    "hash": "sha256-ynH8Q/2lx4HQTnQNXkaKFPpyiY3SNNiOtIr6TrUBWxA=",
+                    "rev": "aa789d9bd566b9865add4070dc6777b3266c64e9",
                     "url": "https://skia.googlesource.com/skia.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4334,8 +4334,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-84BgjMG6ZOFk4YBa6sKQ/4kqR7zjA2W8A3ZnD+k40Es=",
-                    "rev": "235050a0df6db2c9d92a419af2b72fbf3b2dd73b",
+                    "hash": "sha256-3HhlZ6uCSq8T5a6N6TC7VkMBY3xkFoQUZbqpUUE4nro=",
+                    "rev": "c9b3cfcab30ace06c21f9b48a0f0a34805e81e9d",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4457,7 +4457,7 @@
             }
         },
         "modules": "150",
-        "node": "24.22.1",
-        "version": "45.2.1"
+        "node": "24.22.2",
+        "version": "45.2.3"
     }
 }
