From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 2.1.6 -> 2.1.7
Date: Sat, 27 Jun 2026 20:12:05 +0000
Message-ID: <536112.patch.e71316445638@nixpkgs.nixlore.dev>
In-Reply-To: <536112@nixpkgs.nixlore.dev>
References: <536112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536112/commits/e7131644563844db868bccc9010686a945fcf413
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
index 17d119145eb7..89b22dc95ae9 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -2,14 +2,14 @@
   "audio_service_mpris": "sha256-IVv1ioBpiK0VbnOFqnc9NbNn3Z+l9VN2clpCQjckBRo=",
   "audio_service_win": "sha256-OZq2waTr0WLJ6uki/VLdUBdDdui25PvXnMNFohs7gjs=",
   "desktop_webview_window": "sha256-KWON5aTPlVVrLidmnfpV+syWPYEngChOvkN7miIFjvE=",
-  "media_kit": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
-  "media_kit_libs_android_video": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
-  "media_kit_libs_ios_video": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
-  "media_kit_libs_linux": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
-  "media_kit_libs_macos_video": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
-  "media_kit_libs_ohos": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
-  "media_kit_libs_video": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
-  "media_kit_libs_windows_video": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
-  "media_kit_video": "sha256-JnMA/Q3DcuD/if7vAu8ZztKVBtfXAQb3SmXmT+dxVmQ=",
+  "media_kit": "sha256-/HZQjVpT1MmsBvj7vwwS4z6z1KPkLogsdg57/y48kvs=",
+  "media_kit_libs_android_video": "sha256-/HZQjVpT1MmsBvj7vwwS4z6z1KPkLogsdg57/y48kvs=",
+  "media_kit_libs_ios_video": "sha256-/HZQjVpT1MmsBvj7vwwS4z6z1KPkLogsdg57/y48kvs=",
+  "media_kit_libs_linux": "sha256-/HZQjVpT1MmsBvj7vwwS4z6z1KPkLogsdg57/y48kvs=",
+  "media_kit_libs_macos_video": "sha256-/HZQjVpT1MmsBvj7vwwS4z6z1KPkLogsdg57/y48kvs=",
+  "media_kit_libs_ohos": "sha256-/HZQjVpT1MmsBvj7vwwS4z6z1KPkLogsdg57/y48kvs=",
+  "media_kit_libs_video": "sha256-/HZQjVpT1MmsBvj7vwwS4z6z1KPkLogsdg57/y48kvs=",
+  "media_kit_libs_windows_video": "sha256-/HZQjVpT1MmsBvj7vwwS4z6z1KPkLogsdg57/y48kvs=",
+  "media_kit_video": "sha256-/HZQjVpT1MmsBvj7vwwS4z6z1KPkLogsdg57/y48kvs=",
   "webview_windows": "sha256-afBTwbam9YA0xvIYMtiJe+CKi8GWit1HqDR3J72r2o0="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index ed5ba9b6df0c..511e88086d0e 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -18,13 +18,13 @@
 }:
 
 let
-  version = "2.1.6";
+  version = "2.1.7";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-J3lpzCVbw5syvErfVTntgY6dvMj6ITT+3CMPZRaAUk8=";
+    hash = "sha256-+xt5Cd9GF13LY/MoL3R104npoBcTv000VPXvI3yYycU=";
   };
 in
 flutter.buildFlutterApplication {
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index dd63ea21b2dc..dabba39e1aec 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -1151,8 +1151,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
-        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
+        "resolved-ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1162,8 +1162,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
-        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
+        "resolved-ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1173,8 +1173,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
-        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
+        "resolved-ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1184,8 +1184,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
-        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
+        "resolved-ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1195,8 +1195,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
-        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
+        "resolved-ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1206,8 +1206,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ohos/media_kit_libs_ohos",
-        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
-        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
+        "resolved-ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1217,8 +1217,8 @@
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
-        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
+        "resolved-ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1228,8 +1228,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
-        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
+        "resolved-ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1239,8 +1239,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
-        "resolved-ref": "87cdfef7dc4c14653068a1174d5eeaa7627e5a88",
+        "ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
+        "resolved-ref": "11d02cb804b8faf944137834a1b0ac80880a4079",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -2396,6 +2396,6 @@
   },
   "sdks": {
     "dart": ">=3.11.0 <4.0.0",
-    "flutter": ">=3.44.2"
+    "flutter": ">=3.44.3"
   }
 }
