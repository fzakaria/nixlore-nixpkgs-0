From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] electron-source.electron_45: 45.2.3 -> 45.3.1
Date: Wed, 18 Nov 2026 14:21:53 +0000
Message-ID: <589934.patch.b97041c466a8@nixpkgs.nixlore.dev>
In-Reply-To: <589934@nixpkgs.nixlore.dev>
References: <589934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589934/commits/b97041c466a811a1c6591870a3c3c02b3c95b47d
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.3.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.2.3...v45.3.1

(cherry picked from commit 3bdc78927dfa4fb0d41cf1a41ebe6de4263cf9c9)
---
 pkgs/development/tools/electron/info.json | 38 +++++++++++------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 6e240fc70fa3..644d030c85ad 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2927,7 +2927,7 @@
         "version": "44.11.4"
     },
     "45": {
-        "chrome": "156.0.8078.80",
+        "chrome": "156.0.8078.96",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2936,15 +2936,15 @@
                     "version": "0-unstable-2026-09-28"
                 }
             },
-            "version": "156.0.8078.80"
+            "version": "156.0.8078.96"
         },
         "chromium_npm_hash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-tUBZN2SxfVCd5tEy14nNnP706sXPy549JnR51fOag/w=",
+                    "hash": "sha256-zuboxZVzGVAJZh4XHu1u1njPqYthILj5T/46uEYZLxs=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "156.0.8078.80",
+                    "tag": "156.0.8078.96",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2991,10 +2991,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-jKfhexudq6gXViHqmvCH/N6VRgyJ4dXkppKbk5Ifggs=",
+                    "hash": "sha256-t/x/N+UW+PRnIeyFepgkw1FHv3+zN+XLJo3SE7/SMZI=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v45.2.3"
+                    "tag": "v45.3.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -3024,8 +3024,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-KYCjI3BrREBHvwtCgioPz+38GXWOffEez9sZqpZDmS0=",
-                    "rev": "127e783de33425c27a70a3f48da9d9202d6a0745",
+                    "hash": "sha256-kZr/gk9004kxFpHUgQkEs1gdcOhUI7Bt8DPPg8OL3r8=",
+                    "rev": "f10470c77e4810ece55cbe8e08469a31610e92f4",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3216,8 +3216,8 @@
             },
             "src/third_party/dawn": {
                 "args": {
-                    "hash": "sha256-dqhsoLcd9v5DEXxUll1c5/cNQMbk/EXhM5fR7T/ch3E=",
-                    "rev": "8114a24a35eed1db88d1d897e8bd193a8c334712",
+                    "hash": "sha256-JlQdL/AiyHYLd1Zvjn4z+sjeawTw5v++bBdkIzxIzbE=",
+                    "rev": "8bc8ddaf2862f417b8b4e3ffc016adcc8f37ac04",
                     "url": "https://dawn.googlesource.com/dawn.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3288,8 +3288,8 @@
             },
             "src/third_party/devtools-frontend/src": {
                 "args": {
-                    "hash": "sha256-fICLXlsXpQz1/AIAau3hdFwGBm/6WCZmHxuPmxs2ThI=",
-                    "rev": "8c62f844ad8e0664ff41a633bfc17c472f1c5fd6",
+                    "hash": "sha256-Ud0WGqCfyC+KpqrhyqKLCCNne7svA2QryQjJ1DsWixU=",
+                    "rev": "904b77f9fcadfba90bc2d34e370ffeac1e9603d5",
                     "url": "https://chromium.googlesource.com/devtools/devtools-frontend"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3521,8 +3521,8 @@
             },
             "src/third_party/icu": {
                 "args": {
-                    "hash": "sha256-jMH5pspG5VdIjZDBtE4cVgsta4vWKIdzS3O0iTnPTyU=",
-                    "rev": "2a51536dfb3b448bdf3dae70c782ea2879c90904",
+                    "hash": "sha256-NyI7WHTxiynOyYkkQAnaXsBsJDNlCtKiJNLpSGKwPxU=",
+                    "rev": "c670d124c9b6aa92c0b492cf543808300e0e6103",
                     "url": "https://chromium.googlesource.com/chromium/deps/icu.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4002,8 +4002,8 @@
             },
             "src/third_party/skia": {
                 "args": {
-                    "hash": "sha256-ynH8Q/2lx4HQTnQNXkaKFPpyiY3SNNiOtIr6TrUBWxA=",
-                    "rev": "aa789d9bd566b9865add4070dc6777b3266c64e9",
+                    "hash": "sha256-V1cKIFv6YCbEjqQk9hAgeITKyQaD2xYUnEWFW6772OE=",
+                    "rev": "ea1e651d7a105f5ca327dfd65d28957957279e2e",
                     "url": "https://skia.googlesource.com/skia.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4334,8 +4334,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-3HhlZ6uCSq8T5a6N6TC7VkMBY3xkFoQUZbqpUUE4nro=",
-                    "rev": "c9b3cfcab30ace06c21f9b48a0f0a34805e81e9d",
+                    "hash": "sha256-gX2+HIMFfySP8HkWlufuIeqSU3XT7tc9sVCYYDCxBVY=",
+                    "rev": "6500240d220d9eaba51ea0012f60e926fe4b6472",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4458,6 +4458,6 @@
         },
         "modules": "150",
         "node": "24.22.2",
-        "version": "45.2.3"
+        "version": "45.3.1"
     }
 }
