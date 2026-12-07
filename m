From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 2.4.7 -> 2.4.8
Date: Mon, 07 Dec 2026 09:54:48 +0000
Message-ID: <598688.patch.55924b9fa87e@nixpkgs.nixlore.dev>
In-Reply-To: <598688@nixpkgs.nixlore.dev>
References: <598688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598688/commits/55924b9fa87ea11c4f6542dc440e35151663d3ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   |  4 ++--
 pkgs/by-name/ka/kazumi/package.nix       |  4 ++--
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 14 +++++++-------
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index 0efa13a31a19..a719a629bd2b 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -2,7 +2,7 @@
   "audio_service_mpris": "sha256-g+RP5iCXAyjTLs9xqfFS5Qa+SAMm9alYRuGmoRuEN20=",
   "audio_service_win": "sha256-OZq2waTr0WLJ6uki/VLdUBdDdui25PvXnMNFohs7gjs=",
   "desktop_webview_window": "sha256-33jAu2QVHYJoXp8Kgl9HJTccCd/YwBRO6MVXNgRARVU=",
-  "media_kit": "sha256-izG96+u//jALziZYoiWReeQpQDcx+P7Uby3z2BuBpFI=",
-  "media_kit_video": "sha256-izG96+u//jALziZYoiWReeQpQDcx+P7Uby3z2BuBpFI=",
+  "media_kit": "sha256-DBLN7wog5uoFpjCnGY/m+ag2JEJ06FkMxfjF0iE4LwU=",
+  "media_kit_video": "sha256-DBLN7wog5uoFpjCnGY/m+ag2JEJ06FkMxfjF0iE4LwU=",
   "webview_windows": "sha256-BCj9yXUN/qkfmIK4o1VX+vErT3ckfUcxxR0AtTq9lwI="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 32bd02e20ad0..88dffeaf6680 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -25,13 +25,13 @@
 }:
 
 let
-  version = "2.4.7";
+  version = "2.4.8";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-ARbTn1mavekqf9k08m26d+aGPEiQmIygXcGcQ5sLlyA=";
+    hash = "sha256-sbKeevnRgbnq0IqbkzRaL49OkwODUdU2zKyClsaO2dk=";
   };
 
   echDeps = lib.importJSON ./ech-http-deps.json;
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index b68c9914177d..773a8a38ca7f 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -1261,8 +1261,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "484639aca5ffc754a65876c22f01dbb070225732",
-        "resolved-ref": "484639aca5ffc754a65876c22f01dbb070225732",
+        "ref": "7b5dd6cd72cf7f98def6ad8a71f67f9817b296be",
+        "resolved-ref": "7b5dd6cd72cf7f98def6ad8a71f67f9817b296be",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1272,8 +1272,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "484639aca5ffc754a65876c22f01dbb070225732",
-        "resolved-ref": "484639aca5ffc754a65876c22f01dbb070225732",
+        "ref": "7b5dd6cd72cf7f98def6ad8a71f67f9817b296be",
+        "resolved-ref": "7b5dd6cd72cf7f98def6ad8a71f67f9817b296be",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1500,7 +1500,7 @@
       "version": "2.2.1"
     },
     "path_provider_platform_interface": {
-      "dependency": "direct dev",
+      "dependency": "direct main",
       "description": {
         "name": "path_provider_platform_interface",
         "sha256": "88f5779f72ba699763fa3a3b06aa4bf6de76c8e5de842cf6f29e2e06476c2334",
@@ -1510,7 +1510,7 @@
       "version": "2.1.2"
     },
     "path_provider_windows": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "path_provider_windows",
         "sha256": "bd6f00dbd873bfb70d0761682da2b3a2c2fccc2b9e84c495821639601d81afe7",
@@ -2429,6 +2429,6 @@
   },
   "sdks": {
     "dart": ">=3.13.0-0 <4.0.0",
-    "flutter": ">=3.50.1"
+    "flutter": ">=3.50.2"
   }
 }
