From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 1.9.1 -> 1.9.2
Date: Sat, 06 Dec 2025 22:20:14 +0000
Message-ID: <468547.patch.76e2a4fc7a81@nixpkgs.nixlore.dev>
In-Reply-To: <468547@nixpkgs.nixlore.dev>
References: <468547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468547/commits/76e2a4fc7a810dcaebd990daed937256e8aff85a
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   | 16 +++++------
 pkgs/by-name/ka/kazumi/package.nix       |  4 +--
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 34 ++++++++++++------------
 3 files changed, 27 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index fb256a6b6a97..f6050f9912b9 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -1,12 +1,12 @@
 {
   "desktop_webview_window": "sha256-FSI/R9HvAJWQttY8oaAmBYygUliv/bw3hmwty7PRUjE=",
-  "media_kit": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
-  "media_kit_libs_android_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
-  "media_kit_libs_ios_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
-  "media_kit_libs_linux": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
-  "media_kit_libs_macos_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
-  "media_kit_libs_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
-  "media_kit_libs_windows_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
-  "media_kit_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
+  "media_kit_libs_android_video": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
+  "media_kit_libs_ios_video": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
+  "media_kit_libs_linux": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
+  "media_kit_libs_macos_video": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
+  "media_kit_libs_video": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
+  "media_kit_libs_windows_video": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
+  "media_kit_video": "sha256-XP1Oh9Vignk5XTAiITg9MfdFXH/SZzyMNtnpuHFb2Q8=",
   "webview_windows": "sha256-6Uk4H2SYhjrs1+/27FmlWopDyM09Mc7SqFJ4syg3dDU="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 9ac635e0ae62..8b4b09c5d3d9 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -18,13 +18,13 @@
 }:
 
 let
-  version = "1.9.1";
+  version = "1.9.2";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-NGJp4F2b6SCy83p9IHekAH1jB8BDQZwMKU8BKS/hyq0=";
+    hash = "sha256-PrXgYp0WAbR/b6nSmcQDfJXkuYqtWD7QB1RIiVRFFY0=";
   };
 in
 flutter338.buildFlutterApplication {
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index 67076991abe3..5feadbea6d01 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -969,8 +969,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
-        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -980,8 +980,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
-        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -991,8 +991,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
-        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1002,8 +1002,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
-        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1013,8 +1013,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
-        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1024,8 +1024,8 @@
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
-        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1035,8 +1035,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
-        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1046,8 +1046,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
-        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "ref": "480c1e182fdb300ba975b2160765965f79a9b955",
+        "resolved-ref": "480c1e182fdb300ba975b2160765965f79a9b955",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -2203,6 +2203,6 @@
   },
   "sdks": {
     "dart": ">=3.8.0 <4.0.0",
-    "flutter": ">=3.38.3"
+    "flutter": ">=3.38.4"
   }
 }
