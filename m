From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fladder: 0.10.2 -> 0.10.3
Date: Mon, 13 Apr 2026 18:31:26 +0000
Message-ID: <509664.patch.76784306b048@nixpkgs.nixlore.dev>
In-Reply-To: <509664@nixpkgs.nixlore.dev>
References: <509664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509664/commits/76784306b04830807ff467f82179c80b003259ba
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/package.nix       |  4 ++--
 pkgs/by-name/fl/fladder/pubspec.lock.json | 20 ++++++++++++++++++++
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index 6d0c5fb6aaf4..f5fd73a3a53e 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -22,13 +22,13 @@ in
 
 flutter.buildFlutterApplication (finalAttrs: {
   pname = "fladder";
-  version = "0.10.2";
+  version = "0.10.3";
 
   src = fetchFromGitHub {
     owner = "DonutWare";
     repo = "Fladder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D2FFIBRWi66TRB4LkUWZu/jc+edVXo70FZDzGFh11Wk=";
+    hash = "sha256-0eFHylRi2UVaKRG7K3tDZVscgoiL5xFrtFhZiJxj4Mk=";
   };
 
   inherit targetFlutterPlatform;
diff --git a/pkgs/by-name/fl/fladder/pubspec.lock.json b/pkgs/by-name/fl/fladder/pubspec.lock.json
index ccddce04be62..272ea5e91c8f 100644
--- a/pkgs/by-name/fl/fladder/pubspec.lock.json
+++ b/pkgs/by-name/fl/fladder/pubspec.lock.json
@@ -90,6 +90,16 @@
       "source": "hosted",
       "version": "0.18.18"
     },
+    "audio_service_mpris": {
+      "dependency": "direct main",
+      "description": {
+        "name": "audio_service_mpris",
+        "sha256": "fdab1ae1f659c6db36d5cc396e46e4ee9663caefa6153f8453fcd01d57567c08",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "0.2.0"
+    },
     "audio_service_platform_interface": {
       "dependency": "transitive",
       "description": {
@@ -2968,6 +2978,16 @@
       "source": "hosted",
       "version": "15.0.2"
     },
+    "volume_controller": {
+      "dependency": "direct main",
+      "description": {
+        "name": "volume_controller",
+        "sha256": "5c1a13d2ea99d2f6753e7c660d0d3fab541f36da3999cafeb17b66fe49759ad7",
+        "url": "https://pub.dev"
+      },
+      "source": "hosted",
+      "version": "3.4.1"
+    },
     "wakelock_plus": {
       "dependency": "direct main",
       "description": {
