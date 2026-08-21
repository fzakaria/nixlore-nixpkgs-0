From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/31] electron-source.electron_44: 44.0.0 -> 44.3.0
Date: Fri, 21 Aug 2026 14:45:50 +0000
Message-ID: <555084.patch.0a292023f6dc@nixpkgs.nixlore.dev>
In-Reply-To: <555084@nixpkgs.nixlore.dev>
References: <555084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555084/commits/0a292023f6dc717f88513a79247396519c5dfe2d
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.3.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.0.0...v44.3.0

(cherry picked from commit 300272e60ba980d2b26214f5b127006c3a144296)
---
 pkgs/development/tools/electron/info.json | 42 +++++++++++------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 5ab0779f48c3..76e2003d314f 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2844,7 +2844,7 @@
         "version": "43.6.0"
     },
     "44": {
-        "chrome": "152.0.7977.54",
+        "chrome": "152.0.7977.78",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2853,15 +2853,15 @@
                     "version": "0-unstable-2026-07-23"
                 }
             },
-            "version": "152.0.7977.54"
+            "version": "152.0.7977.78"
         },
         "chromium_npm_hash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-rra0dGs2nBEBMyIRtefVZD0A++sNa1mK3QZkUH76GV8=",
+                    "hash": "sha256-+++z44EqfZH44EKiaqChyFAwRtkJaS/fdydjE+Hktco=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "152.0.7977.54",
+                    "tag": "152.0.7977.78",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2908,10 +2908,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-F3o4zDDA75HyeoJVTpv/zWzsl6FpfINvnFjRdOHKQJ8=",
+                    "hash": "sha256-Gu54g5p/RZGZXsMSK8yKGoT5xYTK5zvBrM69AEQjwb0=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v44.0.0"
+                    "tag": "v44.3.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2941,8 +2941,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-wM2cyXeOlQLgleuYirckIIc8QFw7HY7LyC8QRmaovFc=",
-                    "rev": "e68ad989e7b507ceb28ec1b2a272b20a289be60f",
+                    "hash": "sha256-3ZCIFT7j944HWPOiADQa88TQZctLej5vbrBFA/FwyHw=",
+                    "rev": "736ed80c7552a4b267bd54a282b971aa4555cb3e",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3141,8 +3141,8 @@
             },
             "src/third_party/dawn": {
                 "args": {
-                    "hash": "sha256-YMgRmVMXo1Ra5M034zij/ik/1aHpb3veK4VWsKHIwhI=",
-                    "rev": "571752c9cb3ed36a3194854374984427794c4dda",
+                    "hash": "sha256-Xd1FsdIBO6hzNECnNnXR0306woHl5/L+5WZ/pxTlYfA=",
+                    "rev": "ab8827bc57b176eeaa89f71324130c02d4d41145",
                     "url": "https://dawn.googlesource.com/dawn.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3213,8 +3213,8 @@
             },
             "src/third_party/devtools-frontend/src": {
                 "args": {
-                    "hash": "sha256-5HF5Xa8pMgYWiNnY9mj0xyjceETUjbMY7Ms/t8GEI9s=",
-                    "rev": "e5ca7f51140bc98ac0bfea5bc14411cb6e398e32",
+                    "hash": "sha256-vZxKC/QD2dHNnVm9OZI1Bo0Jdnn+AJhFpXYSXXF7JsA=",
+                    "rev": "04db1f5240b636511ec4e9058a78f8274a7f65ee",
                     "url": "https://chromium.googlesource.com/devtools/devtools-frontend"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3261,10 +3261,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-Pecc7wFTAcQmeCsXN6RGTuO1Wqyei+ChbpsJ7yBRHJI=",
+                    "hash": "sha256-X7aZh0QOm79anmh77QRiHGRSi8TERuWnWXrcPqDYPjY=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.18.1"
+                    "tag": "v24.20.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3671,8 +3671,8 @@
             },
             "src/third_party/libyuv": {
                 "args": {
-                    "hash": "sha256-EaivUnUzPNWP0mFgTcNBjqzGMkLfxhxThtWHYhzrcdw=",
-                    "rev": "b56492e2dfc064f65ef27fed9c45d9bbfc2e2ad2",
+                    "hash": "sha256-Ievf2MXM7VX9+R85N3i2W+1jZSbt5mvy1SCNc0iqJYw=",
+                    "rev": "26e56be0f984af3dae4d0c0ab7a0bac8ac20e1b0",
                     "url": "https://chromium.googlesource.com/libyuv/libyuv.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4243,15 +4243,15 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-uelbLFdcEbsVzgM+zL8IOw3O5BkA5dLWhZ0iicdM5KY=",
-                    "rev": "8ec91943739dc102471544c77ec9c864f185af5b",
+                    "hash": "sha256-ZHEmeSe8r226gjazm91GYqlfbM9a5yi8KnFv4iAWFKE=",
+                    "rev": "3de6ffffbfdcf265e9f11a5c9d1cfb4d486d7550",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
             }
         },
         "electron_yarn_data": {
-            "hash": "sha256-QyoDHWl1v0CKn7yHEGukm2GWPiGtb9vTQBEBcsJzqwI=",
+            "hash": "sha256-Qxv2r3kAYGwB0tVDoZeLqv2exBNdRCABFFrJXQ+X2jE=",
             "missing_hashes": {
                 "@oxfmt/binding-android-arm-eabi@npm:0.42.0": "42c08d87ce491086843070241f8777fa2cb968f4a08f67b3f6c33a8f67e0b3eac50eae146daede743e90e3bc32326951c5188814eea02e9c3e4a9764a4b492ba",
                 "@oxfmt/binding-android-arm64@npm:0.42.0": "73e6609498d05c655c6a435af9f3e4f341137c260c7ae27fbb0377573574ca5200bd9f187aa90d442879733bbd0c4e91ae023c3b4579c9a57413a0b2922c023a",
@@ -4294,7 +4294,7 @@
             }
         },
         "modules": "149",
-        "node": "24.18.1",
-        "version": "44.0.0"
+        "node": "24.20.0",
+        "version": "44.3.0"
     }
 }
