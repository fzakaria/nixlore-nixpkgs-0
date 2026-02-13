From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium,chromedriver: 145.0.7632.45 -> 145.0.7632.67
Date: Fri, 13 Feb 2026 00:55:34 +0000
Message-ID: <489971.patch.616c4e419d0e@nixpkgs.nixlore.dev>
In-Reply-To: <489971@nixpkgs.nixlore.dev>
References: <489971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489971/commits/616c4e419d0e265ca7244447d5d2668c35f2f10f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/02/stable-channel-update-for-desktop_12.html

Contains a hotfix for https://issues.chromium.org/issues/483672730

(cherry picked from commit 05e06135a46ec37b93f943fc5e2c192337ada4ec)
---
 .../networking/browsers/chromium/info.json           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index a3eeedb8ba5c..47b92b26c9dd 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,10 +1,10 @@
 {
   "chromium": {
-    "version": "145.0.7632.45",
+    "version": "145.0.7632.67",
     "chromedriver": {
-      "version": "145.0.7632.46",
-      "hash_darwin": "sha256-YlrKWY4DAef7/GsKtieINI2JUrHpWhVaC80rkYIkyVI=",
-      "hash_darwin_aarch64": "sha256-6TJw2tYOYXmIANa2X7pZHCrIcW8fKHo5b8ReHepVlhE="
+      "version": "145.0.7632.68",
+      "hash_darwin": "sha256-ZdAqfL/eWKZPl8+8aFDRfNIE40WWrHGEICo3IuJJbSQ=",
+      "hash_darwin_aarch64": "sha256-4/IK3uZs4PPuZoxJrJXhxEvJay2HfAk272S143SLnZA="
     },
     "deps": {
       "depot_tools": {
@@ -21,8 +21,8 @@
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "7ad2aeb6be38786b2bf653d667d3df01e68d3c40",
-        "hash": "sha256-l/gxUE0itdUQXLRAR2cp72hu21dgecZvWLC5Br0SPuo=",
+        "rev": "87da8db4955d72b610645049c3458f787e7aaf0e",
+        "hash": "sha256-1yOwFxisQ8QHQ0OZ2bhmZtxTPzPAiHnbDdHha8A8sFU=",
         "recompress": true
       },
       "src/third_party/clang-format/script": {
