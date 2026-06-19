From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 2.1.4 -> 2.1.6
Date: Fri, 19 Jun 2026 08:10:35 +0000
Message-ID: <533216.patch.e5a49fbdf57a@nixpkgs.nixlore.dev>
In-Reply-To: <533216@nixpkgs.nixlore.dev>
References: <533216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533216/commits/e5a49fbdf57a4ab6420766d6134a51de1d95b874
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   | 18 +++++------
 pkgs/by-name/ka/kazumi/package.nix       |  4 +--
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 38 ++++++++++++------------
 3 files changed, 30 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index ca269ae4d04d..17d119145eb7 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -2,14 +2,14 @@
   "audio_service_mpris": "sha256-IVv1ioBpiK0VbnOFqnc9NbNn3Z+l9VN2clpCQjckBRo=",
   "audio_service_win": "sha256-OZq2waTr0WLJ6uki/VLdUBdDdui25PvXnMNFohs7gjs=",
   "desktop_webview_window": "sha256-KWON5aTPlVVrLidmnfpV+syWPYEngChOvkN7miIFjvE=",
-  "media_kit": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
-  "media_kit_libs_android_video": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
-  "media_kit_libs_ios_video": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
-  "media_kit_libs_linux": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
-  "media_kit_libs_macos_video": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
-  "media_kit_libs_ohos": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
-  "media_kit_libs_video": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
-  "media_kit_libs_windows_video": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
-  "media_kit_video": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
+  "media_kit": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
+  "media_kit_libs_android_video": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
+  "media_kit_libs_ios_video": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
+  "media_kit_libs_linux": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
+  "media_kit_libs_macos_video": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
+  "media_kit_libs_ohos": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
+  "media_kit_libs_video": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
+  "media_kit_libs_windows_video": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
+  "media_kit_video": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
   "webview_windows": "sha256-afBTwbam9YA0xvIYMtiJe+CKi8GWit1HqDR3J72r2o0="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 222e4e390873..ed5ba9b6df0c 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -18,13 +18,13 @@
 }:
 
 let
-  version = "2.1.4";
+  version = "2.1.6";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-rGziris2/4UiedviO+2L4cguC4DLGGCuGc1GK/Lyr3c=";
+    hash = "sha256-J3lpzCVbw5syvErfVTntgY6dvMj6ITT+3CMPZRaAUk8=";
   };
 in
 flutter.buildFlutterApplication {
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index 0b7aaff48812..dd63ea21b2dc 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -1151,8 +1151,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
-        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1162,8 +1162,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
-        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1173,8 +1173,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
-        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1184,8 +1184,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
-        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1195,8 +1195,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
-        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1206,8 +1206,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ohos/media_kit_libs_ohos",
-        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
-        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1217,8 +1217,8 @@
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
-        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1228,8 +1228,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
-        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1239,8 +1239,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
-        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -2396,6 +2396,6 @@
   },
   "sdks": {
     "dart": ">=3.11.0 <4.0.0",
-    "flutter": ">=3.44.1"
+    "flutter": ">=3.44.2"
   }
 }
