From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kazumi: 1.9.6 -> 2.0.2
Date: Thu, 12 Feb 2026 23:50:24 +0000
Message-ID: <489958.patch.353ececb11a8@nixpkgs.nixlore.dev>
In-Reply-To: <489958@nixpkgs.nixlore.dev>
References: <489958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489958/commits/353ececb11a8c2cafe3439c81ddb6b30074f3ea6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kazumi/git-hashes.json   |  21 ++--
 pkgs/by-name/ka/kazumi/package.nix       |   4 +-
 pkgs/by-name/ka/kazumi/pubspec.lock.json | 139 ++++++++++++-----------
 3 files changed, 83 insertions(+), 81 deletions(-)

diff --git a/pkgs/by-name/ka/kazumi/git-hashes.json b/pkgs/by-name/ka/kazumi/git-hashes.json
index 4c30eaaf5a27..b8cb0b1d50ca 100644
--- a/pkgs/by-name/ka/kazumi/git-hashes.json
+++ b/pkgs/by-name/ka/kazumi/git-hashes.json
@@ -1,12 +1,13 @@
 {
-  "desktop_webview_window": "sha256-kkBPJvPVAChzk9eDL5xwZvonWobChW0C5dGQYTlQ8qA=",
-  "media_kit": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
-  "media_kit_libs_android_video": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
-  "media_kit_libs_ios_video": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
-  "media_kit_libs_linux": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
-  "media_kit_libs_macos_video": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
-  "media_kit_libs_video": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
-  "media_kit_libs_windows_video": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
-  "media_kit_video": "sha256-Az58j17UwEKYrxpJGlswhxMTEkO573xFsEijH0Od3v4=",
-  "webview_windows": "sha256-pDnCv8tkeeaodMcNggHOyvPPkoCfd0hvopTg1Uvx0sM="
+  "desktop_webview_window": "sha256-4nTulOxPTV7sePokTY7xJTwulyucvf4JZKw860P8pbA=",
+  "media_kit": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
+  "media_kit_libs_android_video": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
+  "media_kit_libs_ios_video": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
+  "media_kit_libs_linux": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
+  "media_kit_libs_macos_video": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
+  "media_kit_libs_ohos": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
+  "media_kit_libs_video": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
+  "media_kit_libs_windows_video": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
+  "media_kit_video": "sha256-lYTMz1sUqJXUaNo0ejfXwQsxjxFjuVpENTS1Ucasboc=",
+  "webview_windows": "sha256-CFB1eh9eQaHIz1l3hW2GSn5mpja8dZRsS2Ln11CVAX4="
 }
diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
index 4acbd37484ec..1c4665d12b89 100644
--- a/pkgs/by-name/ka/kazumi/package.nix
+++ b/pkgs/by-name/ka/kazumi/package.nix
@@ -18,13 +18,13 @@
 }:
 
 let
-  version = "1.9.6";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "Predidit";
     repo = "Kazumi";
     tag = version;
-    hash = "sha256-SNPG+k03RhNuveNaDSscPQeaqh0QXkpqZ2D1JvMtAYM=";
+    hash = "sha256-81CWJJr+vOF6WJbO/7sZuAkBfy7cNsUUTpxTUnaM0fg=";
   };
 in
 flutter338.buildFlutterApplication {
diff --git a/pkgs/by-name/ka/kazumi/pubspec.lock.json b/pkgs/by-name/ka/kazumi/pubspec.lock.json
index 235c135f9b47..99c6c33e470e 100644
--- a/pkgs/by-name/ka/kazumi/pubspec.lock.json
+++ b/pkgs/by-name/ka/kazumi/pubspec.lock.json
@@ -214,11 +214,11 @@
       "dependency": "transitive",
       "description": {
         "name": "characters",
-        "sha256": "f71061c654a3380576a52b451dd5532377954cf9dbd272a78fc8479606670803",
+        "sha256": "faf38497bda5ead2a8c7615f4f7939df04333478bf32e4173fcb06d428b5716b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.4.0"
+      "version": "1.4.1"
     },
     "checked_yaml": {
       "dependency": "transitive",
@@ -364,8 +364,8 @@
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "5a07358",
-        "resolved-ref": "5a07358d2f52a0cd01a767ba6d998f5e32170426",
+        "ref": "297b39532c426263d2fa9fde4d70d2b5bdfc8059",
+        "resolved-ref": "297b39532c426263d2fa9fde4d70d2b5bdfc8059",
         "url": "https://github.com/Predidit/linux_webview_window.git"
       },
       "source": "git",
@@ -507,6 +507,16 @@
       "source": "hosted",
       "version": "0.6.0"
     },
+    "flutter_foreground_task": {
+      "dependency": "direct main",
+      "description": {
+        "name": "flutter_foreground_task",
+        "sha256": "48ea45056155a99fb30b15f14f4039a044d925bc85f381ed0b2d3b00a60b99de",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "9.2.0"
+    },
     "flutter_inappwebview_android": {
       "dependency": "direct main",
       "description": {
@@ -889,28 +899,28 @@
       "dependency": "transitive",
       "description": {
         "name": "matcher",
-        "sha256": "dc58c723c3c24bf8d3e2d3ad3f2f9d7bd9cf43ec6feaa64181775e60190153f2",
+        "sha256": "12956d0ad8390bbcc63ca2e1469c0619946ccb52809807067a7020d57e647aa6",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.12.17"
+      "version": "0.12.18"
     },
     "material_color_utilities": {
       "dependency": "direct main",
       "description": {
         "name": "material_color_utilities",
-        "sha256": "f7142bb1154231d7ea5f96bc7bde4bda2a0945d2806bb11670e30b850d56bdec",
+        "sha256": "9c337007e82b1889149c82ed242ed1cb24a66044e30979c44912381e9be4c48b",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.11.1"
+      "version": "0.13.0"
     },
     "media_kit": {
       "dependency": "direct main",
       "description": {
         "path": "media_kit",
-        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
-        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -920,8 +930,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/android/media_kit_libs_android_video",
-        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
-        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -931,8 +941,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/ios/media_kit_libs_ios_video",
-        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
-        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -942,8 +952,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/linux/media_kit_libs_linux",
-        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
-        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -953,19 +963,30 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/macos/media_kit_libs_macos_video",
-        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
-        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
       "version": "1.1.4"
     },
+    "media_kit_libs_ohos": {
+      "dependency": "direct overridden",
+      "description": {
+        "path": "libs/ohos/media_kit_libs_ohos",
+        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "url": "https://github.com/Predidit/media-kit.git"
+      },
+      "source": "git",
+      "version": "1.0.0"
+    },
     "media_kit_libs_video": {
       "dependency": "direct main",
       "description": {
         "path": "libs/universal/media_kit_libs_video",
-        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
-        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -975,8 +996,8 @@
       "dependency": "direct overridden",
       "description": {
         "path": "libs/windows/media_kit_libs_windows_video",
-        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
-        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -986,8 +1007,8 @@
       "dependency": "direct main",
       "description": {
         "path": "media_kit_video",
-        "ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
-        "resolved-ref": "c04ddeead9ab468a3b5ddab0ee3789c77635841e",
+        "ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
+        "resolved-ref": "190b4ce29d7edbec4243cba54119f047056ddb4f",
         "url": "https://github.com/Predidit/media-kit.git"
       },
       "source": "git",
@@ -1373,6 +1394,16 @@
       "source": "hosted",
       "version": "2.1.2"
     },
+    "screen_brightness_ohos": {
+      "dependency": "direct main",
+      "description": {
+        "name": "screen_brightness_ohos",
+        "sha256": "a93a263dcd39b5c56e589eb495bcd001ce65cdd96ff12ab1350683559d5c5bb7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.1.2"
+    },
     "screen_brightness_platform_interface": {
       "dependency": "direct main",
       "description": {
@@ -1713,11 +1744,11 @@
       "dependency": "transitive",
       "description": {
         "name": "test_api",
-        "sha256": "ab2726c1a94d3176a45960b6234466ec367179b87dd74f1611adb1f3b5fb9d55",
+        "sha256": "19a78f63e83d3a61f00826d09bc2f60e191bf3504183c001262be6ac75589fb8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.7"
+      "version": "0.7.8"
     },
     "tray_manager": {
       "dependency": "direct main",
@@ -1939,6 +1970,16 @@
       "source": "hosted",
       "version": "1.3.3"
     },
+    "wakelock_plus_ohos": {
+      "dependency": "transitive",
+      "description": {
+        "name": "wakelock_plus_ohos",
+        "sha256": "b22af297411555b5ec0fe43ec2960cd5f019dd23b83853214ebe6dcc97b337bd",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.0.3"
+    },
     "wakelock_plus_platform_interface": {
       "dependency": "transitive",
       "description": {
@@ -1999,52 +2040,12 @@
       "source": "hosted",
       "version": "1.2.2"
     },
-    "webview_flutter": {
-      "dependency": "direct main",
-      "description": {
-        "name": "webview_flutter",
-        "sha256": "a3da219916aba44947d3a5478b1927876a09781174b5a2b67fa5be0555154bf9",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.13.1"
-    },
-    "webview_flutter_android": {
-      "dependency": "transitive",
-      "description": {
-        "name": "webview_flutter_android",
-        "sha256": "414174cacd339046a1a6dbf93cac62422194c676fed11119ccf228b81640e887",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "4.9.1"
-    },
-    "webview_flutter_platform_interface": {
-      "dependency": "transitive",
-      "description": {
-        "name": "webview_flutter_platform_interface",
-        "sha256": "63d26ee3aca7256a83ccb576a50272edd7cfc80573a4305caa98985feb493ee0",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "2.14.0"
-    },
-    "webview_flutter_wkwebview": {
-      "dependency": "transitive",
-      "description": {
-        "name": "webview_flutter_wkwebview",
-        "sha256": "fb46db8216131a3e55bcf44040ca808423539bc6732e7ed34fb6d8044e3d512f",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.23.0"
-    },
     "webview_windows": {
       "dependency": "direct main",
       "description": {
         "path": ".",
-        "ref": "9962cb9416f867d9ce9f409ccd6784e78c5f72ca",
-        "resolved-ref": "9962cb9416f867d9ce9f409ccd6784e78c5f72ca",
+        "ref": "9b9aabb2452e53d8d32bf59d571520fdfbaa7c21",
+        "resolved-ref": "9b9aabb2452e53d8d32bf59d571520fdfbaa7c21",
         "url": "https://github.com/Predidit/flutter-webview-windows.git"
       },
       "source": "git",
@@ -2133,6 +2134,6 @@
   },
   "sdks": {
     "dart": ">=3.9.0 <4.0.0",
-    "flutter": ">=3.38.9"
+    "flutter": ">=3.41.0"
   }
 }
