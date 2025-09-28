From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] proxypin: 1.2.1 -> 1.2.2
Date: Sun, 28 Sep 2025 02:36:41 +0000
Message-ID: <446819.patch.7cb747515cfc@nixpkgs.nixlore.dev>
In-Reply-To: <446819@nixpkgs.nixlore.dev>
References: <446819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446819/commits/7cb747515cfcf7d27a1abee23291d273856d6913
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxypin/package.nix       |  4 +-
 pkgs/by-name/pr/proxypin/pubspec.lock.json | 66 +++++++++-------------
 2 files changed, 30 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/pr/proxypin/package.nix b/pkgs/by-name/pr/proxypin/package.nix
index 5ba1de09927a..427045e499c6 100644
--- a/pkgs/by-name/pr/proxypin/package.nix
+++ b/pkgs/by-name/pr/proxypin/package.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "1.2.1";
+  version = "1.2.2";
 in
 flutter332.buildFlutterApplication {
   pname = "proxypin";
@@ -19,7 +19,7 @@ flutter332.buildFlutterApplication {
     owner = "wanghongenpin";
     repo = "proxypin";
     tag = "v${version}";
-    hash = "sha256-qZX9FLfsCkl7w8RakzUBRd19NcpmBE4xeWISxp+HTgM=";
+    hash = "sha256-aMBUQkG/sZ7M9GzxKpO56MuGPRFLRGjrFpvsIUGDgkA=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/pr/proxypin/pubspec.lock.json b/pkgs/by-name/pr/proxypin/pubspec.lock.json
index c6b531708e75..adb857de7988 100644
--- a/pkgs/by-name/pr/proxypin/pubspec.lock.json
+++ b/pkgs/by-name/pr/proxypin/pubspec.lock.json
@@ -104,11 +104,11 @@
       "dependency": "transitive",
       "description": {
         "name": "cross_file",
-        "sha256": "7caf6a750a0c04effbb52a676dce9a4a592e10ad35c34d6d2d0e4811160d5670",
+        "sha256": "942a4791cd385a68ccb3b32c71c427aba508a1bb949b86dff2adbe4049f16239",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.3.4+2"
+      "version": "0.3.5"
     },
     "crypto": {
       "dependency": "transitive",
@@ -308,11 +308,11 @@
       "dependency": "transitive",
       "description": {
         "name": "flutter_plugin_android_lifecycle",
-        "sha256": "b0694b7fb1689b0e6cc193b3f1fcac6423c4f93c74fb20b806c6b6f196db0c31",
+        "sha256": "c2fe1001710127dfa7da89977a08d591398370d099aacdaa6d44da7eb14b8476",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.0.30"
+      "version": "2.0.31"
     },
     "flutter_qr_reader_plus": {
       "dependency": "direct main",
@@ -490,11 +490,11 @@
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
     "macos_window_utils": {
       "dependency": "direct main",
@@ -580,11 +580,11 @@
       "dependency": "transitive",
       "description": {
         "name": "path_provider_android",
-        "sha256": "993381400e94d18469750e5b9dcb8206f15bc09f9da86b9e44a9b0092a0066db",
+        "sha256": "3b4c1fc3aa55ddc9cd4aa6759984330d5c8e66aa7702a6223c61540dc6380c37",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "2.2.18"
+      "version": "2.2.19"
     },
     "path_provider_foundation": {
       "dependency": "transitive",
@@ -932,16 +932,6 @@
       "source": "hosted",
       "version": "1.10.1"
     },
-    "sprintf": {
-      "dependency": "transitive",
-      "description": {
-        "name": "sprintf",
-        "sha256": "1fc9ffe69d4df602376b52949af107d8f5703b77cda567c4d7d86a0693120f23",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "7.0.0"
-    },
     "stack_trace": {
       "dependency": "transitive",
       "description": {
@@ -1116,11 +1106,11 @@
       "dependency": "transitive",
       "description": {
         "name": "uuid",
-        "sha256": "a5be9ef6618a7ac1e964353ef476418026db906c4facdedaa299b7a2e71690ff",
+        "sha256": "a11b666489b1954e01d992f3d601b1804a33937b5a8fe677bd26b8a9f96f96e8",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "4.5.1"
+      "version": "4.5.2"
     },
     "vclibs": {
       "dependency": "direct main",
@@ -1166,11 +1156,11 @@
       "dependency": "transitive",
       "description": {
         "name": "win32",
-        "sha256": "66814138c3562338d05613a6e368ed8cfb237ad6d64a9e9334be3f309acfca03",
+        "sha256": "d7cb55e04cd34096cd3a79b3330245f54cb96a370a1c27adb3c84b917de8b08e",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.14.0"
+      "version": "5.15.0"
     },
     "win32_registry": {
       "dependency": "transitive",
@@ -1226,81 +1216,81 @@
       "dependency": "direct main",
       "description": {
         "name": "zstandard",
-        "sha256": "f1635a33fedc97ea4140fb7f41ae0f591f23c171079ed1054a2a99423bbb21cd",
+        "sha256": "d2cae71d34dfdd014525259be2f84ebc2a738c94cc4232515df44a1415dde9d3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.27"
+      "version": "1.3.29"
     },
     "zstandard_android": {
       "dependency": "transitive",
       "description": {
         "name": "zstandard_android",
-        "sha256": "e345f280c23fa6d679797a7c5ad93862f02109ee3039b27262a82af574abae23",
+        "sha256": "7d85d814f147faa7a33d5cd5b5610dea451a57f95b34f98c93723bb2f2efbf98",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.27"
+      "version": "1.3.29"
     },
     "zstandard_ios": {
       "dependency": "transitive",
       "description": {
         "name": "zstandard_ios",
-        "sha256": "824319352d9a88259e43a8e344b9ef4db54cf09cd6053792563a8ad9257e38f9",
+        "sha256": "50e6b3d05ad6ecf8def65c9fae46d4b786edd89150fd2bb207cdcef918946f0d",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.27"
+      "version": "1.3.29"
     },
     "zstandard_linux": {
       "dependency": "transitive",
       "description": {
         "name": "zstandard_linux",
-        "sha256": "65bf0d25e7e930866615b9a22c16ad36603b6800f8030fcd5538b2f1ce8c6ac0",
+        "sha256": "66a61f7839016671a18448b73dab1910f7390bd9ab15bc118c8591381103f5b2",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.27"
+      "version": "1.3.29"
     },
     "zstandard_macos": {
       "dependency": "transitive",
       "description": {
         "name": "zstandard_macos",
-        "sha256": "876a9eaacbf4a94392e8514b56305c1b6bea042dd17891e7527a7c859a3ab984",
+        "sha256": "f4e02dc613f9d0c960edad8a330b41c4e0f0a548aea26668a12f45eebacd6aa1",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.27"
+      "version": "1.3.29"
     },
     "zstandard_platform_interface": {
       "dependency": "transitive",
       "description": {
         "name": "zstandard_platform_interface",
-        "sha256": "0b82c4a43552eccc92033a6504ab2ac442d9456f20132b08296bafd41a807e2f",
+        "sha256": "0261e2ce3520eace49e5d1e766e69a8c2613d24f0805c94e08544a139ad20e48",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.27"
+      "version": "1.3.29"
     },
     "zstandard_web": {
       "dependency": "transitive",
       "description": {
         "name": "zstandard_web",
-        "sha256": "a72a265fd5f1092ff916e49fa7669c306dbaf161454780d446f88e626d55804c",
+        "sha256": "ed0d385dab253fefbe7c42e4eb7b58d3f2425713420402cc3f3b281d5a49e8a7",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.27"
+      "version": "1.3.29"
     },
     "zstandard_windows": {
       "dependency": "transitive",
       "description": {
         "name": "zstandard_windows",
-        "sha256": "2095eae95f774973088fcbddc094a4ed11d2cac6d731911c987a0c06e743dddd",
+        "sha256": "86bbd10b9d563dd22eedd4df94904078ac443d8f941b79a72c4fda534da76461",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.3.27"
+      "version": "1.3.29"
     }
   },
   "sdks": {
