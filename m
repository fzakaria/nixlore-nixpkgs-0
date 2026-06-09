From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 2.1.3 -> 2.1.4
Date: Tue, 09 Jun 2026 23:22:11 +0000
Message-ID: <530127.patch.47f2f25308df@nixpkgs.nixlore.dev>
In-Reply-To: <530127@nixpkgs.nixlore.dev>
References: <530127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530127/commits/47f2f25308df6e3167b0a405f0a123b6b5dd510b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   | 18 +++++-----
 pkgs/by-name/ka/kazumi/package.nix       |  4 +--
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 42 ++++++++++++------------
 3 files changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index 740dbb06f326..ca269ae4d04d 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -2,14 +2,14 @@
   "audio_service_mpris": "sha256-IVv1ioBpiK0VbnOFqnc9NbNn3Z+l9VN2clpCQjckBRo=",
   "audio_service_win": "sha256-OZq2waTr0WLJ6uki/VLdUBdDdui25PvXnMNFohs7gjs=",
   "desktop_webview_window": "sha256-KWON5aTPlVVrLidmnfpV+syWPYEngChOvkN7miIFjvE=",
-  "media_kit": "sha256-Hdraxdr2rVGnKGYq7+IidQCN2YHYgytoaVfqZnlhPu4=",
-  "media_kit_libs_android_video": "sha256-Hdraxdr2rVGnKGYq7+IidQCN2YHYgytoaVfqZnlhPu4=",
-  "media_kit_libs_ios_video": "sha256-Hdraxdr2rVGnKGYq7+IidQCN2YHYgytoaVfqZnlhPu4=",
-  "media_kit_libs_linux": "sha256-Hdraxdr2rVGnKGYq7+IidQCN2YHYgytoaVfqZnlhPu4=",
-  "media_kit_libs_macos_video": "sha256-Hdraxdr2rVGnKGYq7+IidQCN2YHYgytoaVfqZnlhPu4=",
-  "media_kit_libs_ohos": "sha256-Hdraxdr2rVGnKGYq7+IidQCN2YHYgytoaVfqZnlhPu4=",
-  "media_kit_libs_video": "sha256-Hdraxdr2rVGnKGYq7+IidQCN2YHYgytoaVfqZnlhPu4=",
-  "media_kit_libs_windows_video": "sha256-Hdraxdr2rVGnKGYq7+IidQCN2YHYgytoaVfqZnlhPu4=",
-  "media_kit_video": "sha256-Hdraxdr2rVGnKGYq7+IidQCN2YHYgytoaVfqZnlhPu4=",
+  "media_kit": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
+  "media_kit_libs_android_video": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
+  "media_kit_libs_ios_video": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
+  "media_kit_libs_linux": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
+  "media_kit_libs_macos_video": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
+  "media_kit_libs_ohos": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
+  "media_kit_libs_video": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
+  "media_kit_libs_windows_video": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
+  "media_kit_video": "sha256-jbpGouOPjbZjF9gsNdNs6HMNqsNxIgb/UMG3NF7O+fw=",
   "webview_windows": "sha256-afBTwbam9YA0xvIYMtiJe+CKi8GWit1HqDR3J72r2o0="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index e760af510ddc..222e4e390873 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -18,13 +18,13 @@
 }:
 
 let
-  version = "2.1.3";
+  version = "2.1.4";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-GpHLqqvjfgLRICIHO7YPLdzrQWHexJlg0ilqCJkkOfw=";
+    hash = "sha256-rGziris2/4UiedviO+2L4cguC4DLGGCuGc1GK/Lyr3c=";
   };
 in
 flutter.buildFlutterApplication {
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index 8a467b2833d7..0b7aaff48812 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -785,11 +785,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_volume_controller",
-        "sha256": "27b95004d8abd7c6b24a63e555d721ef5f958fbe54551246567b72321494c6c8",
+        "sha256": "78297fd48ce6330d39a11a4c1ae219a3256249f99dec34cfbe9323d2cbb5ebb9",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.0"
+      "version": "2.0.1"
     },
     "flutter_web_plugins": {
       "dependency": "transitive",
@@ -1151,8 +1151,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
-        "resolved-ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
+        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1162,8 +1162,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
-        "resolved-ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
+        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1173,8 +1173,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
-        "resolved-ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
+        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1184,8 +1184,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
-        "resolved-ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
+        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1195,8 +1195,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
-        "resolved-ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
+        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1206,8 +1206,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ohos/media_kit_libs_ohos",
-        "ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
-        "resolved-ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
+        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1217,8 +1217,8 @@
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
-        "resolved-ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
+        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1228,8 +1228,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
-        "resolved-ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
+        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1239,8 +1239,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
-        "resolved-ref": "13b332ad3fd4cd5d84c64670eceda48a6d54504e",
+        "ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
+        "resolved-ref": "a7d4a070fb4b66cf794893a88a1686156daf20be",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -2396,6 +2396,6 @@
   },
   "sdks": {
     "dart": ">=3.11.0 <4.0.0",
-    "flutter": ">=3.44.0"
+    "flutter": ">=3.44.1"
   }
 }
