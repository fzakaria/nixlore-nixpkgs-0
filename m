From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 2.4.4 -> 2.4.7
Date: Fri, 27 Nov 2026 08:42:51 +0000
Message-ID: <594020.patch.81203953a964@nixpkgs.nixlore.dev>
In-Reply-To: <594020@nixpkgs.nixlore.dev>
References: <594020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594020/commits/81203953a964ad8da25e645803af71cb87ed0a96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   |  8 ++++----
 pkgs/by-name/ka/kazumi/package.nix       |  4 ++--
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 24 ++++++++++++------------
 3 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index 7ee8bac92d42..0efa13a31a19 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -1,8 +1,8 @@
 {
-  "audio_service_mpris": "sha256-IVv1ioBpiK0VbnOFqnc9NbNn3Z+l9VN2clpCQjckBRo=",
+  "audio_service_mpris": "sha256-g+RP5iCXAyjTLs9xqfFS5Qa+SAMm9alYRuGmoRuEN20=",
   "audio_service_win": "sha256-OZq2waTr0WLJ6uki/VLdUBdDdui25PvXnMNFohs7gjs=",
-  "desktop_webview_window": "sha256-KWON5aTPlVVrLidmnfpV+syWPYEngChOvkN7miIFjvE=",
-  "media_kit": "sha256-WA0Jw5B3ryx9a2YMw3i7elY7ULKr3qxrC0g0HUup+M0=",
-  "media_kit_video": "sha256-WA0Jw5B3ryx9a2YMw3i7elY7ULKr3qxrC0g0HUup+M0=",
+  "desktop_webview_window": "sha256-33jAu2QVHYJoXp8Kgl9HJTccCd/YwBRO6MVXNgRARVU=",
+  "media_kit": "sha256-izG96+u//jALziZYoiWReeQpQDcx+P7Uby3z2BuBpFI=",
+  "media_kit_video": "sha256-izG96+u//jALziZYoiWReeQpQDcx+P7Uby3z2BuBpFI=",
   "webview_windows": "sha256-BCj9yXUN/qkfmIK4o1VX+vErT3ckfUcxxR0AtTq9lwI="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 5a7cd24ac35c..32bd02e20ad0 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -25,13 +25,13 @@
 }:
 
 let
-  version = "2.4.4";
+  version = "2.4.7";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-ipmUwW3o7TakkbFGqVUQmP9koCUiIedYu/hNtxKFjs8=";
+    hash = "sha256-ARbTn1mavekqf9k08m26d+aGPEiQmIygXcGcQ5sLlyA=";
   };
 
   echDeps = lib.importJSON ./ech-http-deps.json;
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index 15729f6e9e61..b68c9914177d 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -124,12 +124,12 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "d30b53fb7dbdd8f10ceda7447fe0a0218711a220",
-        "resolved-ref": "d30b53fb7dbdd8f10ceda7447fe0a0218711a220",
+        "ref": "5c8de436994fab2ab4326bc2bbefca7c660b95aa",
+        "resolved-ref": "5c8de436994fab2ab4326bc2bbefca7c660b95aa",
         "url": "https://github.com/Predidit/audio-service-mpris.git"
       },
       "source": "git",
-      "version": "1.0.0-beta.1"
+      "version": "1.0.0-beta.3"
     },
     "audio_service_platform_interface": {
       "dependency": "transitive",
@@ -456,18 +456,18 @@
       "dependency": "transitive",
       "description": {
         "name": "dbus",
-        "sha256": "d0c98dcd4f5169878b6cf8f6e0a52403a9dff371a3e2f019697accbf6f44a270",
+        "sha256": "a48d5da28e89bd02196e80d81ed8d7954923d00a0f4a68cc20b575038f023383",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.12"
+      "version": "0.7.15"
     },
     "desktop_webview_window": {
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "b429f8ba6b8a99cd0f7eb5fe8d1621f325635c3d",
-        "resolved-ref": "b429f8ba6b8a99cd0f7eb5fe8d1621f325635c3d",
+        "ref": "8b0d1a625795f2ec679f844349e11f77249f41b0",
+        "resolved-ref": "8b0d1a625795f2ec679f844349e11f77249f41b0",
         "url": "https://github.com/Predidit/linux_webview_window.git"
       },
       "source": "git",
@@ -1261,8 +1261,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "cd75bcfe94ba45ebb6f6b940c68e072d079aee14",
-        "resolved-ref": "cd75bcfe94ba45ebb6f6b940c68e072d079aee14",
+        "ref": "484639aca5ffc754a65876c22f01dbb070225732",
+        "resolved-ref": "484639aca5ffc754a65876c22f01dbb070225732",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1272,8 +1272,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "cd75bcfe94ba45ebb6f6b940c68e072d079aee14",
-        "resolved-ref": "cd75bcfe94ba45ebb6f6b940c68e072d079aee14",
+        "ref": "484639aca5ffc754a65876c22f01dbb070225732",
+        "resolved-ref": "484639aca5ffc754a65876c22f01dbb070225732",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -2429,6 +2429,6 @@
   },
   "sdks": {
     "dart": ">=3.13.0-0 <4.0.0",
-    "flutter": "3.50.0"
+    "flutter": ">=3.50.1"
   }
 }
