From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] electron-source.electron_45: 45.3.1 -> 45.3.2
Date: Wed, 18 Nov 2026 14:21:54 +0000
Message-ID: <589934.patch.de6bdd8bf810@nixpkgs.nixlore.dev>
In-Reply-To: <589934@nixpkgs.nixlore.dev>
References: <589934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589934/commits/de6bdd8bf8102c7f612a8947563b068a296c6eb8
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.3.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.3.1...v45.3.2

(cherry picked from commit 6b90de56add61964f03b087c2015c100ed53b768)
---
 pkgs/development/tools/electron/info.json | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 644d030c85ad..ce53b722d1e0 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2927,7 +2927,7 @@
         "version": "44.11.4"
     },
     "45": {
-        "chrome": "156.0.8078.96",
+        "chrome": "156.0.8078.100",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2936,15 +2936,15 @@
                     "version": "0-unstable-2026-09-28"
                 }
             },
-            "version": "156.0.8078.96"
+            "version": "156.0.8078.100"
         },
         "chromium_npm_hash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-zuboxZVzGVAJZh4XHu1u1njPqYthILj5T/46uEYZLxs=",
+                    "hash": "sha256-/s4EFLxijK+96BAjQeSThGFvR+Mr9PFCDMs4Qp0sV+E=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "156.0.8078.96",
+                    "tag": "156.0.8078.100",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2991,10 +2991,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-t/x/N+UW+PRnIeyFepgkw1FHv3+zN+XLJo3SE7/SMZI=",
+                    "hash": "sha256-IZe/ox0//hJ1/I9yix6xGLsNjSiTx+lBIavvL8OdGnU=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v45.3.1"
+                    "tag": "v45.3.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4002,8 +4002,8 @@
             },
             "src/third_party/skia": {
                 "args": {
-                    "hash": "sha256-V1cKIFv6YCbEjqQk9hAgeITKyQaD2xYUnEWFW6772OE=",
-                    "rev": "ea1e651d7a105f5ca327dfd65d28957957279e2e",
+                    "hash": "sha256-A3kKI8dZDDbkvo0QRcuh3Gd1A0vaoj1hBwkKCX4EYts=",
+                    "rev": "b9d4bd31151a23702bc2cb76e7ea053c0f48daa5",
                     "url": "https://skia.googlesource.com/skia.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4334,8 +4334,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-gX2+HIMFfySP8HkWlufuIeqSU3XT7tc9sVCYYDCxBVY=",
-                    "rev": "6500240d220d9eaba51ea0012f60e926fe4b6472",
+                    "hash": "sha256-BLU5tgfZxx2v4GqHHo86ab+fTWmJuTIBzRmBInXEaT8=",
+                    "rev": "5e51e9c6079c7fa65ca75e7919c81ea50734302e",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4458,6 +4458,6 @@
         },
         "modules": "150",
         "node": "24.22.2",
-        "version": "45.3.1"
+        "version": "45.3.2"
     }
 }
