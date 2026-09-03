From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] electron-source.electron_43: 43.4.1 -> 43.5.1
Date: Thu, 03 Sep 2026 16:15:44 +0000
Message-ID: <559572.patch.62a627569f4a@nixpkgs.nixlore.dev>
In-Reply-To: <559572@nixpkgs.nixlore.dev>
References: <559572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559572/commits/62a627569f4ac297fea609ebea60d9b659e3cb7b
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.5.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.4.1...v43.5.1
---
 pkgs/development/tools/electron/info.json | 36 +++++++++++------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index fe8c04d3a257..318d2b5cf354 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2820,7 +2820,7 @@
         "version": "42.11.1"
     },
     "43": {
-        "chrome": "150.0.7871.224",
+        "chrome": "150.0.7871.250",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2829,15 +2829,15 @@
                     "version": "0-unstable-2026-05-27"
                 }
             },
-            "version": "150.0.7871.224"
+            "version": "150.0.7871.250"
         },
         "chromium_npm_hash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-xlUNimJaRCiZKGaj3YtbVp2v8/jxbPiQHeSwX7o9ILQ=",
+                    "hash": "sha256-S1dNeHATdNesZCAskUoDpeTByyK3ha1Bp2st0h5t95M=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "150.0.7871.224",
+                    "tag": "150.0.7871.250",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2884,10 +2884,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-sZMQ9KBxmW9xv5CiBgy0YBrxV2xlwrOWXR+f3YEp0H0=",
+                    "hash": "sha256-Ei/8x4SvIkfwJys0hNCmUD+JaZdmYHUbFYncz65S4CE=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.4.1"
+                    "tag": "v43.5.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2917,8 +2917,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-JzxdmLqaXc5vmaiXjVnatgXzKF1MmT1gBoQ/iTjjggU=",
-                    "rev": "674c1eb24c1250ddf5911ac46b5373cd084d4e78",
+                    "hash": "sha256-5gf5LF3HQKxo0cMxdHraOaZ6IEvgLPn6f7aRQ00cy/U=",
+                    "rev": "c5bf49e78850a5335a8fa2a7bfb53b559fbfc927",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3117,8 +3117,8 @@
             },
             "src/third_party/dawn": {
                 "args": {
-                    "hash": "sha256-ZcfSMBvdAdEJQv+qfwAe8EFHPAfPtuKLTIR5lDRKP3Q=",
-                    "rev": "d089fc91e7e4881362463faf8efe9ae435e34660",
+                    "hash": "sha256-SsKkaGpwBqkFDnRSnGX4cxDAtv8eijFjvPgFsMEXSIE=",
+                    "rev": "b8cea1289d76a80e877e0d751ef3a35088256e89",
                     "url": "https://dawn.googlesource.com/dawn.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3229,10 +3229,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-Pecc7wFTAcQmeCsXN6RGTuO1Wqyei+ChbpsJ7yBRHJI=",
+                    "hash": "sha256-wronyuFX5JzPJgMKWh8FaBx/hG6jopj/OdwyBxRhPGM=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.18.1"
+                    "tag": "v24.19.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3872,8 +3872,8 @@
             },
             "src/third_party/skia": {
                 "args": {
-                    "hash": "sha256-Aux2Gp3Fgu5me3jZbwRAouGpEPIMzo/dQGkQLZJNf2Y=",
-                    "rev": "a81173f17b197686dc1e6c78515de86e92ddc861",
+                    "hash": "sha256-4T1L7Z4Y3D9MUy/RslpF2NgeOrCEuqBt+Tvo/pQjm5o=",
+                    "rev": "9c7b2dffb2433f5a0cc2b77f06025a09126807ed",
                     "url": "https://skia.googlesource.com/skia.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4195,8 +4195,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-KCZnCIH6a9oAqMXZDsTuRQZv/JmdhasjlrQ5aYk/el4=",
-                    "rev": "17700469f857c3aaf7e2803a9b77b7b25ced9399",
+                    "hash": "sha256-03FFK614DtmMSqXuG4Ivrox2V/NoH1EwWznL1QX02cw=",
+                    "rev": "c6e16522def1bf4dc2c91e54f5bfffa459168417",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4246,7 +4246,7 @@
             }
         },
         "modules": "148",
-        "node": "24.18.1",
-        "version": "43.4.1"
+        "node": "24.19.0",
+        "version": "43.5.1"
     }
 }
