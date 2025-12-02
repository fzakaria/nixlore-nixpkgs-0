From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 1.9.0 -> 1.9.1
Date: Tue, 02 Dec 2025 18:16:52 +0000
Message-ID: <467222.patch.135f8a098a85@nixpkgs.nixlore.dev>
In-Reply-To: <467222@nixpkgs.nixlore.dev>
References: <467222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467222/commits/135f8a098a85ee24c22057f147c5096d25f60ed6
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
index c028319e7336..fb256a6b6a97 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -1,12 +1,12 @@
 {
-  "desktop_webview_window": "sha256-l5n57iKLgsH4TaBYRaTDEPznzljI0jfOGcvxyYcIW6M=",
-  "media_kit": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "media_kit_libs_android_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "media_kit_libs_ios_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "media_kit_libs_linux": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "media_kit_libs_macos_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "media_kit_libs_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "media_kit_libs_windows_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
-  "media_kit_video": "sha256-/7a9k6BF4dyeyIY4LGSl2xQ2HsP4IQ5m+oeFcvOP1G0=",
+  "desktop_webview_window": "sha256-FSI/R9HvAJWQttY8oaAmBYygUliv/bw3hmwty7PRUjE=",
+  "media_kit": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit_libs_android_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit_libs_ios_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit_libs_linux": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit_libs_macos_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit_libs_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit_libs_windows_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
+  "media_kit_video": "sha256-Uw0bAY+M7GwprZ/K8MYBqChONmAbuuETZo+x1mNcM3s=",
   "webview_windows": "sha256-6Uk4H2SYhjrs1+/27FmlWopDyM09Mc7SqFJ4syg3dDU="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 7599e1c8dab9..9ac635e0ae62 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -18,13 +18,13 @@
 }:
 
 let
-  version = "1.9.0";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-KcZh8T6tf81/bAJj2ZMNynfHWGvzrwxwj0nXbXckJhY=";
+    hash = "sha256-NGJp4F2b6SCy83p9IHekAH1jB8BDQZwMKU8BKS/hyq0=";
   };
 in
 flutter338.buildFlutterApplication {
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index cd43b1a16fad..67076991abe3 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -394,8 +394,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "f95c8d09e66a73dce5465770f6fb41e4a13fad44",
-        "resolved-ref": "f95c8d09e66a73dce5465770f6fb41e4a13fad44",
+        "ref": "b107a03068b8c4249cec4a3b159d56f1326103c5",
+        "resolved-ref": "b107a03068b8c4249cec4a3b159d56f1326103c5",
         "url": "https://github.com/Predidit/linux_webview_window.git"
       },
       "source": "git",
@@ -929,11 +929,11 @@
       "dependency": "direct main",
       "description": {
         "name": "logger",
-        "sha256": "55d6c23a6c15db14920e037fe7e0dc32e7cdaf3b64b4b25df2d541b5b6b81c0c",
+        "sha256": "a7967e31b703831a893bbc3c3dd11db08126fe5f369b5c648a36f821979f5be3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.6.1"
+      "version": "2.6.2"
     },
     "logging": {
       "dependency": "transitive",
@@ -969,8 +969,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
-        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -980,8 +980,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
-        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -991,8 +991,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
-        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1002,8 +1002,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
-        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1013,8 +1013,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
-        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1024,8 +1024,8 @@
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
-        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1035,8 +1035,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
-        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1046,8 +1046,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
-        "resolved-ref": "13a209a0af921d117be7f1aac6f9066949e39db9",
+        "ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
+        "resolved-ref": "cfbac4f170d25cd4d48bbe352c07ad147ee710f6",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -2203,6 +2203,6 @@
   },
   "sdks": {
     "dart": ">=3.8.0 <4.0.0",
-    "flutter": ">=3.38.1"
+    "flutter": ">=3.38.3"
   }
 }
