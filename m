From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/47] kazumi: 1.9.2 -> 1.9.3
Date: Mon, 15 Dec 2025 09:52:27 +0000
Message-ID: <470977.patch.f7abc708b6f3@nixpkgs.nixlore.dev>
In-Reply-To: <470977@nixpkgs.nixlore.dev>
References: <470977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470977/commits/f7abc708b6f3fde86d1c5feaf38c2014c2ef47ba
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   | 16 ++++++------
 pkgs/by-name/ka/kazumi/package.nix       |  4 +--
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 32 ++++++++++++------------
 3 files changed, 26 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index f6050f9912b9..f007ae4e6982 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -1,12 +1,12 @@
 {
   "desktop_webview_window": "sha256-FSI/R9HvAJWQttY8oaAmBYygUliv/bw3hmwty7PRUjE=",
-  "media_kit": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
-  "media_kit_libs_android_video": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
-  "media_kit_libs_ios_video": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
-  "media_kit_libs_linux": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
-  "media_kit_libs_macos_video": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
-  "media_kit_libs_video": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
-  "media_kit_libs_windows_video": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
-  "media_kit_video": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
+  "media_kit": "sha256-czcPlptRiyxdLzRVICnkg08IBAElAY0qRf3hs5jTbKM=",
+  "media_kit_libs_android_video": "sha256-czcPlptRiyxdLzRVICnkg08IBAElAY0qRf3hs5jTbKM=",
+  "media_kit_libs_ios_video": "sha256-czcPlptRiyxdLzRVICnkg08IBAElAY0qRf3hs5jTbKM=",
+  "media_kit_libs_linux": "sha256-czcPlptRiyxdLzRVICnkg08IBAElAY0qRf3hs5jTbKM=",
+  "media_kit_libs_macos_video": "sha256-czcPlptRiyxdLzRVICnkg08IBAElAY0qRf3hs5jTbKM=",
+  "media_kit_libs_video": "sha256-czcPlptRiyxdLzRVICnkg08IBAElAY0qRf3hs5jTbKM=",
+  "media_kit_libs_windows_video": "sha256-czcPlptRiyxdLzRVICnkg08IBAElAY0qRf3hs5jTbKM=",
+  "media_kit_video": "sha256-czcPlptRiyxdLzRVICnkg08IBAElAY0qRf3hs5jTbKM=",
   "webview_windows": "sha256-6Uk4H2SYhjrs1+/27FmlWopDyM09Mc7SqFJ4syg3dDU="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 8b4b09c5d3d9..30fa64a74b72 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -18,13 +18,13 @@
 }:
 
 let
-  version = "1.9.2";
+  version = "1.9.3";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-PrXgYp0WAbR/b6nSmcQDfJXkuYqtWD7QB1RIiVRFFY0=";
+    hash = "sha256-ZAc8i7nsJ00rzrOevVd4apb+CJ43rnsTkWGXhsDvrdc=";
   };
 in
 flutter338.buildFlutterApplication {
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index 5feadbea6d01..30ac5f119445 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -969,8 +969,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
-        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
+        "resolved-ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -980,8 +980,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
-        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
+        "resolved-ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -991,8 +991,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
-        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
+        "resolved-ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1002,8 +1002,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
-        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
+        "resolved-ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1013,8 +1013,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
-        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
+        "resolved-ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1024,8 +1024,8 @@
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
-        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
+        "resolved-ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1035,8 +1035,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
-        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
+        "resolved-ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1046,8 +1046,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
-        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
+        "resolved-ref": "66d46c3d77ee15684e0c5c6ed51ac78d819d5e6f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
