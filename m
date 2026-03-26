From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flclash: 0.8.91 -> 0.8.92
Date: Thu, 26 Mar 2026 16:33:33 +0000
Message-ID: <503787.patch.f69b409f2f78@nixpkgs.nixlore.dev>
In-Reply-To: <503787@nixpkgs.nixlore.dev>
References: <503787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503787/commits/f69b409f2f78797fec2653624a83f9eb2fb4e858
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25f899cb08176f026bf4ed8b009e4e746ccd9cd3)
---
 pkgs/by-name/fl/flclash/package.nix       |  6 +-
 pkgs/by-name/fl/flclash/pubspec.lock.json | 94 ++++++++++++++++++++++-
 2 files changed, 95 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fl/flclash/package.nix b/pkgs/by-name/fl/flclash/package.nix
index 08063580d0d5..de60a6a00c3d 100644
--- a/pkgs/by-name/fl/flclash/package.nix
+++ b/pkgs/by-name/fl/flclash/package.nix
@@ -12,7 +12,7 @@
 
 let
   pname = "flclash";
-  version = "0.8.91";
+  version = "0.8.92";
 
   src = fetchFromGitHub {
     owner = "chen08209";
@@ -23,7 +23,7 @@ let
       export GIT_CONFIG_KEY_0=url.https://github.com/.insteadOf
       export GIT_CONFIG_VALUE_0=git@github.com:
     '';
-    hash = "sha256-jQ0phrTWlZZj5sVvnHAuC5h1nbJCcr/0wKw61mZMtes=";
+    hash = "sha256-bPz2QNwhlCZBmjU0ZpRTwNk0TKVTIHH4E6ZJ5+rtaTk=";
     fetchSubmodules = true;
   };
 
@@ -40,7 +40,7 @@ let
 
     modRoot = "core";
 
-    vendorHash = "sha256-/natNGWXF6be7kyLYF2fHg0o0C1zkBAg1k8BAH5Dl9E=";
+    vendorHash = "sha256-/p/Z5vIstuerR5jA0vXXLURSoPqS7IDEIXCa/SFCrLc=";
 
     env.CGO_ENABLED = 0;
 
diff --git a/pkgs/by-name/fl/flclash/pubspec.lock.json b/pkgs/by-name/fl/flclash/pubspec.lock.json
index 11ae906c9485..532d54f5a30e 100644
--- a/pkgs/by-name/fl/flclash/pubspec.lock.json
+++ b/pkgs/by-name/fl/flclash/pubspec.lock.json
@@ -220,6 +220,16 @@
       "source": "hosted",
       "version": "1.4.0"
     },
+    "charcode": {
+      "dependency": "transitive",
+      "description": {
+        "name": "charcode",
+        "sha256": "fb0f1107cac15a5ea6ef0a6ef71a807b9e4267c713bb93e00e92d737cc8dbd8a",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.4.0"
+    },
     "checked_yaml": {
       "dependency": "transitive",
       "description": {
@@ -460,6 +470,36 @@
       "source": "hosted",
       "version": "2.1.1"
     },
+    "drift": {
+      "dependency": "direct main",
+      "description": {
+        "name": "drift",
+        "sha256": "83290a32ae006a7535c5ecf300722cb77177250d9df4ee2becc5fa8a36095114",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.29.0"
+    },
+    "drift_dev": {
+      "dependency": "direct dev",
+      "description": {
+        "name": "drift_dev",
+        "sha256": "6019f827544e77524ffd5134ae0cb75dfd92ef5ef3e269872af92840c929cd43",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.29.0"
+    },
+    "drift_flutter": {
+      "dependency": "direct main",
+      "description": {
+        "name": "drift_flutter",
+        "sha256": "b7534bf320aac5213259aac120670ba67b63a1fd010505babc436ff86083818f",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.7"
+    },
     "dynamic_color": {
       "dependency": "direct main",
       "description": {
@@ -665,6 +705,16 @@
       "source": "sdk",
       "version": "0.0.0"
     },
+    "fractional_indexing": {
+      "dependency": "direct main",
+      "description": {
+        "name": "fractional_indexing",
+        "sha256": "d883a3c0cfd21cb66889e26c7db4366f1097c20dd7615b24269a8a17d76320f2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "1.0.0"
+    },
     "freezed": {
       "dependency": "direct dev",
       "description": {
@@ -939,11 +989,11 @@
       "dependency": "transitive",
       "description": {
         "name": "js",
-        "sha256": "53385261521cc4a0c4658fd0ad07a7d14591cf8fc33abbceae306ddb974888dc",
+        "sha256": "f2c445dce49627136094980615a031419f7f3eb393237e4ecd97ac15dea343f3",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.7.2"
+      "version": "0.6.7"
     },
     "json_annotation": {
       "dependency": "direct main",
@@ -1324,6 +1374,16 @@
       "source": "hosted",
       "version": "0.0.3"
     },
+    "recase": {
+      "dependency": "transitive",
+      "description": {
+        "name": "recase",
+        "sha256": "e4eb4ec2dcdee52dcf99cb4ceabaffc631d7424ee55e56f280bc039737f89213",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "4.1.0"
+    },
     "riverpod": {
       "dependency": "direct main",
       "description": {
@@ -1660,6 +1720,36 @@
       "source": "hosted",
       "version": "2.4.0"
     },
+    "sqlite3": {
+      "dependency": "transitive",
+      "description": {
+        "name": "sqlite3",
+        "sha256": "3145bd74dcdb4fd6f5c6dda4d4e4490a8087d7f286a14dee5d37087290f0f8a2",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "2.9.4"
+    },
+    "sqlite3_flutter_libs": {
+      "dependency": "transitive",
+      "description": {
+        "name": "sqlite3_flutter_libs",
+        "sha256": "1e800ebe7f85a80a66adacaa6febe4d5f4d8b75f244e9838a27cb2ffc7aec08d",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.5.41"
+    },
+    "sqlparser": {
+      "dependency": "transitive",
+      "description": {
+        "name": "sqlparser",
+        "sha256": "162435ede92bcc793ea939fdc0452eef0a73d11f8ed053b58a89792fba749da5",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.42.1"
+    },
     "stack_trace": {
       "dependency": "transitive",
       "description": {
