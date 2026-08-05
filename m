From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plezy: 2.11.0 -> 2.12.1
Date: Wed, 05 Aug 2026 16:25:21 +0000
Message-ID: <549580.patch.4417f57d94ea@nixpkgs.nixlore.dev>
In-Reply-To: <549580@nixpkgs.nixlore.dev>
References: <549580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549580/commits/4417f57d94eacee9553d29b383b4a9d02a27e89e
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plezy/package.nix       |  6 +++---
 pkgs/by-name/pl/plezy/pubspec.lock.json | 22 ++++++++++------------
 2 files changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
index 9ac41d7d0bcd..b5597a551b0f 100644
--- a/pkgs/by-name/pl/plezy/package.nix
+++ b/pkgs/by-name/pl/plezy/package.nix
@@ -27,13 +27,13 @@
 
 let
   pname = "plezy";
-  version = "2.11.0";
+  version = "2.12.1";
 
   src = fetchFromGitHub {
     owner = "edde746";
     repo = "plezy";
     tag = version;
-    hash = "sha256-nv2hYuPZEUkmcM7sVzmcKZm17CHjxmEWlXLdCPKFXU0=";
+    hash = "sha256-Ib1ZBKbuan8GfkxKVytQ5Bn0sPKtDR3o4em4h8p78Xk=";
   };
 
   simdutf = fetchurl {
@@ -146,7 +146,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/edde746/plezy/releases/download/${version}/plezy-macos.dmg";
-      hash = "sha256-cqanTS+PSsdtg9AF/yiVezq8ydgNfVdXEN8DHRLByM8=";
+      hash = "sha256-el4w0SXVo3kQi/aRrozl4q8KGs+Y7kCJeQmpV26+Pvk=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/by-name/pl/plezy/pubspec.lock.json b/pkgs/by-name/pl/plezy/pubspec.lock.json
index 26d8e5da3a9c..334fc5efc3a7 100644
--- a/pkgs/by-name/pl/plezy/pubspec.lock.json
+++ b/pkgs/by-name/pl/plezy/pubspec.lock.json
@@ -1052,7 +1052,7 @@
       "version": "2.6.0"
     },
     "path_provider_linux": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
         "name": "path_provider_linux",
         "sha256": "58c2005f147315b11e9b4a7bc889cd5203e250cba8e3f012dae259b4972b5c16",
@@ -1072,7 +1072,7 @@
       "version": "2.1.3"
     },
     "path_provider_windows": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
         "name": "path_provider_windows",
         "sha256": "bd6f00dbd873bfb70d0761682da2b3a2c2fccc2b9e84c495821639601d81afe7",
@@ -1371,13 +1371,12 @@
       "version": "2.5.6"
     },
     "shared_preferences_linux": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
-        "name": "shared_preferences_linux",
-        "sha256": "580abfd40f415611503cae30adf626e6656dfb2f0cee8f465ece7b6defb40f2f",
-        "url": "https://pub.dev"
+        "path": "packages/shared_preferences_linux",
+        "relative": true
       },
-      "source": "hosted",
+      "source": "path",
       "version": "2.4.1"
     },
     "shared_preferences_platform_interface": {
@@ -1401,13 +1400,12 @@
       "version": "2.4.3"
     },
     "shared_preferences_windows": {
-      "dependency": "transitive",
+      "dependency": "direct dev",
       "description": {
-        "name": "shared_preferences_windows",
-        "sha256": "94ef0f72b2d71bc3e700e025db3710911bd51a71cefb65cc609dd0d9a982e3c1",
-        "url": "https://pub.dev"
+        "path": "packages/shared_preferences_windows",
+        "relative": true
       },
-      "source": "hosted",
+      "source": "path",
       "version": "2.4.1"
     },
     "shelf": {
