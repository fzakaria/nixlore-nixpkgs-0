From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium,chromedriver: 151.0.7922.71 -> 151.0.7922.75
Date: Thu, 06 Aug 2026 01:13:09 +0000
Message-ID: <549711.patch.bf266b71a17e@nixpkgs.nixlore.dev>
In-Reply-To: <549711@nixpkgs.nixlore.dev>
References: <549711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549711/commits/bf266b71a17e560fa82ec399a8fa4c67ed7a3cb7
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/08/stable-channel-update-for-desktop.html

(cherry picked from commit 01cbee65c29584af772a42d3a12dd0a5aa4a79ea)
---
 .../networking/browsers/chromium/info.json       | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 37b319bae574..addd069399e7 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,10 +1,10 @@
 {
   "chromium": {
-    "version": "151.0.7922.71",
+    "version": "151.0.7922.75",
     "chromedriver": {
-      "version": "151.0.7922.72",
-      "hash_darwin": "sha256-2+JQWZQ4ZYsj32eLSu29g06NBnUI1DmS/JP7+rNyjQo=",
-      "hash_darwin_aarch64": "sha256-kWllVPzAaSM5/wDB31d7gQHmFdrTTKIFwj2YkUQE4jE="
+      "version": "151.0.7922.76",
+      "hash_darwin": "sha256-xMvw/32W7CQBVrNnT8M6tM3noFeMcqYeEw+sMAKBpqY=",
+      "hash_darwin_aarch64": "sha256-OzlgQzGpu/yt5Gzck6/opqnxduKrJJnhOcTgIzSOx3c="
     },
     "deps": {
       "depot_tools": {
@@ -21,8 +21,8 @@
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "ef35003457e93c278f911a334b06e4a5f8967e06",
-        "hash": "sha256-t6j280DSQQQwwcD41ldN3uLmOihW/Q2674+rR5qMkGU=",
+        "rev": "1ddc0a2003eb30c3990568d74ed0437451e9c374",
+        "hash": "sha256-QKVYipzVK/TUVdI4k8LLNmmhwAR6xP/Bgc1ZmNjySjo=",
         "recompress": true
       },
       "src/third_party/clang-format/script": {
@@ -657,8 +657,8 @@
       },
       "src/third_party/skia": {
         "url": "https://skia.googlesource.com/skia.git",
-        "rev": "14c2431eaed7c0a097d197caa3669cda996c63b7",
-        "hash": "sha256-i3rLTKer13xHzpiEdMlNS5rQOYSDFmvAVvdYUiizDzA="
+        "rev": "f4eee5c6735d33a829ab2cfbf3fe23d0376e7992",
+        "hash": "sha256-UKewcYGGJrWA+ZJAp5TA3gGQpns+/5L6PlFxpEHWfG8="
       },
       "src/third_party/smhasher/src": {
         "url": "https://chromium.googlesource.com/external/smhasher.git",
