From: "botnk" <github-botnk@korz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-auth: 4.4.8-beta -> 4.4.10
Date: Thu, 13 Nov 2025 10:30:16 +0000
Message-ID: <461201.patch.ff55cc2781a8@nixpkgs.nixlore.dev>
In-Reply-To: <461201@nixpkgs.nixlore.dev>
References: <461201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461201/commits/ff55cc2781a887f2e139219f9ac85b392bda1b23
X-GitHub-Login: botnk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ente-io/ente/releases/tag/auth-v4.4.10
---
 pkgs/by-name/en/ente-auth/package.nix       |  4 +-
 pkgs/by-name/en/ente-auth/pubspec.lock.json | 54 +++++----------------
 2 files changed, 14 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index 447e285135ab..4255015dcef0 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -18,14 +18,14 @@ let
 in
 flutter332.buildFlutterApplication rec {
   pname = "ente-auth";
-  version = "4.4.8-beta";
+  version = "4.4.10";
 
   src = fetchFromGitHub {
     owner = "ente-io";
     repo = "ente";
     sparseCheckout = [ "mobile" ];
     tag = "auth-v${version}";
-    hash = "sha256-3it1tf/Gj8RBF+Htei4LHrXTJACHR4O2kmPPg3SqNfo=";
+    hash = "sha256-JzDFzopXNurkOtdheiQZJ5aBQWu7YZumiHs2RghGeVc=";
   };
 
   sourceRoot = "${src.name}/mobile/apps/auth";
diff --git a/pkgs/by-name/en/ente-auth/pubspec.lock.json b/pkgs/by-name/en/ente-auth/pubspec.lock.json
index 108dfd733cc8..ea7d289622e7 100644
--- a/pkgs/by-name/en/ente-auth/pubspec.lock.json
+++ b/pkgs/by-name/en/ente-auth/pubspec.lock.json
@@ -140,16 +140,6 @@
       "source": "hosted",
       "version": "1.0.6"
     },
-    "bloc": {
-      "dependency": "direct main",
-      "description": {
-        "name": "bloc",
-        "sha256": "52c10575f4445c61dd9e0cafcc6356fdd827c4c64dd7945ef3c4105f6b6ac189",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "9.0.0"
-    },
     "boolean_selector": {
       "dependency": "transitive",
       "description": {
@@ -727,16 +717,6 @@
       "source": "hosted",
       "version": "4.5.2"
     },
-    "flutter_bloc": {
-      "dependency": "direct main",
-      "description": {
-        "name": "flutter_bloc",
-        "sha256": "cf51747952201a455a1c840f8171d273be009b932c75093020f9af64f2123e38",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "9.1.1"
-    },
     "flutter_context_menu": {
       "dependency": "direct main",
       "description": {
@@ -928,11 +908,11 @@
       "dependency": "direct main",
       "description": {
         "name": "flutter_secure_storage",
-        "sha256": "9cad52d75ebc511adfae3d447d5d13da15a55a92c9410e50f67335b6d21d16ea",
+        "sha256": "ffdbb60130e4665d2af814a0267c481bcf522c41ae2e43caf69fa0146876d685",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "9.2.4"
+      "version": "9.0.0"
     },
     "flutter_secure_storage_linux": {
       "dependency": "transitive",
@@ -1196,6 +1176,16 @@
       "source": "hosted",
       "version": "0.1.0"
     },
+    "hugeicons": {
+      "dependency": "direct main",
+      "description": {
+        "name": "hugeicons",
+        "sha256": "b4a695c2100217a0b4d2378f0102d948925c97e37417baa6e2d9cb62ba8fb2f7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.1.0"
+    },
     "image": {
       "dependency": "direct main",
       "description": {
@@ -1457,16 +1447,6 @@
       "source": "hosted",
       "version": "1.4.0"
     },
-    "nested": {
-      "dependency": "transitive",
-      "description": {
-        "name": "nested",
-        "sha256": "03bac4c528c64c95c722ec99280375a6f2fc708eec17c7b3f07253b626cd2a20",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "1.0.0"
-    },
     "nm": {
       "dependency": "transitive",
       "description": {
@@ -1707,16 +1687,6 @@
       "source": "hosted",
       "version": "4.1.0"
     },
-    "provider": {
-      "dependency": "transitive",
-      "description": {
-        "name": "provider",
-        "sha256": "4abbd070a04e9ddc287673bf5a030c7ca8b685ff70218720abab8b092f53dd84",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "6.1.5"
-    },
     "pub_semver": {
       "dependency": "transitive",
       "description": {
