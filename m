From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unsure: 0.5.0-unstable-2026-11-12 -> 0-unstable-2026-11-14
Date: Thu, 26 Nov 2026 14:49:52 +0000
Message-ID: <593670.patch.fec04bea16b2@nixpkgs.nixlore.dev>
In-Reply-To: <593670@nixpkgs.nixlore.dev>
References: <593670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593670/commits/fec04bea16b2324ab681fd200a0bd028509ed29b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unsure/package.nix       |  6 ++---
 pkgs/by-name/un/unsure/pubspec.lock.json | 32 ++++++++----------------
 2 files changed, 14 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/un/unsure/package.nix b/pkgs/by-name/un/unsure/package.nix
index c77d98773fe2..f9fc53f16be4 100644
--- a/pkgs/by-name/un/unsure/package.nix
+++ b/pkgs/by-name/un/unsure/package.nix
@@ -6,15 +6,15 @@
 
 buildDartApplication (finalAttrs: {
   pname = "unsure";
-  version = "0.5.0-unstable-2026-11-12";
+  version = "0-unstable-2026-11-14";
 
   strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "filiph";
     repo = "unsure";
-    rev = "9e2da5ef67fd084891e1962185643064e4ca0f8b";
-    hash = "sha256-gDzNaYFvulK2Fdz86SWYMxFvD+edHK1MJosFvtVkeNE=";
+    rev = "7925917d47a1682ff0794c2bef5f392b99e7b347";
+    hash = "sha256-Tt78IgyZPcC/XAMOe/Ya4LZN1giiCQFLojJUN3WGAt8=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
diff --git a/pkgs/by-name/un/unsure/pubspec.lock.json b/pkgs/by-name/un/unsure/pubspec.lock.json
index 7f3041cb5715..cbbe039ffef3 100644
--- a/pkgs/by-name/un/unsure/pubspec.lock.json
+++ b/pkgs/by-name/un/unsure/pubspec.lock.json
@@ -64,11 +64,11 @@
       "dependency": "transitive",
       "description": {
         "name": "cli_util",
-        "sha256": "89b8801ba49f8b593fbf2d3e59efd0f566c46cd4ba6837ae2610c72b52a0f899",
+        "sha256": "da2a2b22f919995eb427edab07725e2be0b1281ef26770f6ce3a213355565262",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "0.6.0"
+      "version": "0.6.1"
     },
     "collection": {
       "dependency": "transitive",
@@ -94,11 +94,11 @@
       "dependency": "transitive",
       "description": {
         "name": "coverage",
-        "sha256": "ff89e37c19355194e279d26dafe8e4bece46c9ea63a30be4dc68214f5bc290d3",
+        "sha256": "8877574b53777c6627f436538eaf4a0485eebb49e19a3cace38474af60584613",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.16.0"
+      "version": "1.16.2"
     },
     "crypto": {
       "dependency": "transitive",
@@ -184,11 +184,11 @@
       "dependency": "direct dev",
       "description": {
         "name": "lints",
-        "sha256": "a2c3d198cb5ea2e179926622d433331d8b58374ab8f29cdda6e863bd62fd369c",
+        "sha256": "12f842a479589fea194fe5c5a3095abc7be0c1f2ddfa9a0e76aed1dbd26a87df",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "1.0.1"
+      "version": "6.1.0"
     },
     "logging": {
       "dependency": "transitive",
@@ -211,7 +211,7 @@
       "version": "0.12.20"
     },
     "meta": {
-      "dependency": "transitive",
+      "dependency": "direct main",
       "description": {
         "name": "meta",
         "sha256": "307249ce4ff29d58a18e97f6345f539382eb9c9c29ecda628900f31de0443dd9",
@@ -264,11 +264,11 @@
       "dependency": "direct main",
       "description": {
         "name": "petitparser",
-        "sha256": "cb3798bef7fc021ac45b308f4b51208a152792445cce0448c9a4ba5879dd8750",
+        "sha256": "2f1564aadb14215e478563b5406cb80729d022158c01dc50c96013c2f7eb4790",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "5.4.0"
+      "version": "7.1.0"
     },
     "pool": {
       "dependency": "transitive",
@@ -290,16 +290,6 @@
       "source": "hosted",
       "version": "2.2.1"
     },
-    "quiver": {
-      "dependency": "transitive",
-      "description": {
-        "name": "quiver",
-        "sha256": "ea0b925899e64ecdfbf9c7becb60d5b50e706ade44a85b2363be2a22d88117d2",
-        "url": "https://pub.dev"
-      },
-      "source": "hosted",
-      "version": "3.2.2"
-    },
     "shelf": {
       "dependency": "transitive",
       "description": {
@@ -404,11 +394,11 @@
       "dependency": "direct main",
       "description": {
         "name": "t_stats",
-        "sha256": "ebe4babf8fba8140d4a66465707a5f3db43cf31c9159df225fee823973d467c6",
+        "sha256": "8d0eb44f00038bc3baec64de2d22ac006747c622b238f840643920fef94a6411",
         "url": "https://pub.dev"
       },
       "source": "hosted",
-      "version": "3.0.0"
+      "version": "4.0.0"
     },
     "term_glyph": {
       "dependency": "transitive",
