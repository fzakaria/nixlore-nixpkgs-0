From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] electron-source.electron_45: 45.4.1 -> 45.5.0
Date: Fri, 27 Nov 2026 09:30:38 +0000
Message-ID: <594040.patch.af12c520f2f7@nixpkgs.nixlore.dev>
In-Reply-To: <594040@nixpkgs.nixlore.dev>
References: <594040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594040/commits/af12c520f2f7c5f2f0e88ee13c29654e968d9a55
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.5.0
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.4.1...v45.5.0
---
 pkgs/development/tools/electron/info.json | 42 +++++++++++------------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 8a59fc0ade07..41ad90adc6d0 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2927,7 +2927,7 @@
         "version": "44.11.6"
     },
     "45": {
-        "chrome": "156.0.8078.100",
+        "chrome": "156.0.8078.109",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2936,15 +2936,15 @@
                     "version": "0-unstable-2026-09-28"
                 }
             },
-            "version": "156.0.8078.100"
+            "version": "156.0.8078.109"
         },
         "chromium_npm_hash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-/s4EFLxijK+96BAjQeSThGFvR+Mr9PFCDMs4Qp0sV+E=",
+                    "hash": "sha256-2+sQpkspazSSCj3fvRxRgrrfOy2bZm9P5tNaH2jkGxM=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "156.0.8078.100",
+                    "tag": "156.0.8078.109",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2991,10 +2991,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-YJ8ZzGHAxbxsObw/+J2D48/qQwiQRRCrot6z+Gx3F9s=",
+                    "hash": "sha256-wotKGcyJrE86jpQSnjtW7fIyHBqaGifafETgIXjSDXk=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v45.4.1"
+                    "tag": "v45.5.0"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3024,8 +3024,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-kZr/gk9004kxFpHUgQkEs1gdcOhUI7Bt8DPPg8OL3r8=",
-                    "rev": "f10470c77e4810ece55cbe8e08469a31610e92f4",
+                    "hash": "sha256-mWKjy1RieKifL87/ld1Zj+MAxg1KBN7WtL3N7BfZnt0=",
+                    "rev": "44d1e22b80a3cbbd866442fe41457711b702a6b9",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3216,8 +3216,8 @@
             },
             "src/third_party/dawn": {
                 "args": {
-                    "hash": "sha256-JlQdL/AiyHYLd1Zvjn4z+sjeawTw5v++bBdkIzxIzbE=",
-                    "rev": "8bc8ddaf2862f417b8b4e3ffc016adcc8f37ac04",
+                    "hash": "sha256-Jgtifp9mD1O6GhggZU4EHL0Z3e+cmTg+9N9HXyTq1VM=",
+                    "rev": "d2c1eac2db6cc83aa0a38c99239af77a14abf7e7",
                     "url": "https://dawn.googlesource.com/dawn.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3248,8 +3248,8 @@
             },
             "src/third_party/dawn/third_party/directx-shader-compiler/src": {
                 "args": {
-                    "hash": "sha256-KZE9Kl5hDRPOwj6wW14EDx4wPcJy12w3l+s/7I2PhfY=",
-                    "rev": "9757d44faa47de7e8d1bb731c30551ec608624f9",
+                    "hash": "sha256-x4fKMsZmS4qkVXJOxTDTeJnOHzuCAAIBeFFpClUCMWg=",
+                    "rev": "4bf8a638f8aaec6f874c9c1076e29e93b0971383",
                     "url": "https://chromium.googlesource.com/external/github.com/microsoft/DirectXShaderCompiler"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3521,8 +3521,8 @@
             },
             "src/third_party/icu": {
                 "args": {
-                    "hash": "sha256-NyI7WHTxiynOyYkkQAnaXsBsJDNlCtKiJNLpSGKwPxU=",
-                    "rev": "c670d124c9b6aa92c0b492cf543808300e0e6103",
+                    "hash": "sha256-+gYKnnz3YTyWnX9xekotR5KIc05vEm8xFIpvPDKvTHw=",
+                    "rev": "c66ba5d8cda8b645d16778c92c902a871c0fd45c",
                     "url": "https://chromium.googlesource.com/chromium/deps/icu.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3890,8 +3890,8 @@
             },
             "src/third_party/pdfium": {
                 "args": {
-                    "hash": "sha256-DdoMSaiwAb+nyq1Wppyv24S1ooR2XBDl6ydfD4O0t/U=",
-                    "rev": "c97f02a3519c99d5969514970fd8186318cdb2b0",
+                    "hash": "sha256-M/srHhaQaivpYdVLcYo8sGxb4QrjBdLCIM3s/GIMgoY=",
+                    "rev": "8b21800ddb53d8fb88c604bf3c3299be408b8c3f",
                     "url": "https://pdfium.googlesource.com/pdfium.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4002,8 +4002,8 @@
             },
             "src/third_party/skia": {
                 "args": {
-                    "hash": "sha256-A3kKI8dZDDbkvo0QRcuh3Gd1A0vaoj1hBwkKCX4EYts=",
-                    "rev": "b9d4bd31151a23702bc2cb76e7ea053c0f48daa5",
+                    "hash": "sha256-zM60kwBed40NB3Qq6VCopSVUqC0hrnrMmnAItk3XYH0=",
+                    "rev": "27c31ca4152b5b5790d54ce1c8273f139f051a8d",
                     "url": "https://skia.googlesource.com/skia.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4334,8 +4334,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-BLU5tgfZxx2v4GqHHo86ab+fTWmJuTIBzRmBInXEaT8=",
-                    "rev": "5e51e9c6079c7fa65ca75e7919c81ea50734302e",
+                    "hash": "sha256-i1gxFX5V7VnNdo8REstBuqDGlOrxql+3EEuUsgkRV7g=",
+                    "rev": "0c5649e53a4c48bb6e2f4c901404e4d5842f2fc4",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4458,6 +4458,6 @@
         },
         "modules": "150",
         "node": "24.22.3",
-        "version": "45.4.1"
+        "version": "45.5.0"
     }
 }
