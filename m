From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove coconnor
Date: Sun, 20 Sep 2026 10:19:49 +0000
Message-ID: <565194.patch.fcae3a65d6d9@nixpkgs.nixlore.dev>
In-Reply-To: <565194@nixpkgs.nixlore.dev>
References: <565194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565194/commits/fcae3a65d6d97d9ac2925d868f692f98b988415c
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                        | 6 ------
 nixos/tests/transmission.nix                           | 4 ++--
 pkgs/by-name/gu/guvcview/package.nix                   | 2 +-
 pkgs/by-name/ht/htmlunit-driver/package.nix            | 4 +---
 pkgs/by-name/me/memcached/package.nix                  | 2 +-
 pkgs/by-name/no/nordpass/package.nix                   | 2 +-
 pkgs/by-name/se/selenium-server-standalone/package.nix | 4 +---
 pkgs/by-name/tr/traverso/package.nix                   | 2 +-
 8 files changed, 8 insertions(+), 18 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 14ad20ca1d17..282e07ad4ac0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5592,12 +5592,6 @@
     githubId = 1736138;
     email = "cococolanosugar@gmail.com";
   };
-  coconnor = {
-    email = "coreyoconnor@gmail.com";
-    github = "coreyoconnor";
-    githubId = 34317;
-    name = "Corey O'Connor";
-  };
   code-asher = {
     email = "ash@coder.com";
     github = "code-asher";
diff --git a/nixos/tests/transmission.nix b/nixos/tests/transmission.nix
index 406b0df8599d..c6825825035e 100644
--- a/nixos/tests/transmission.nix
+++ b/nixos/tests/transmission.nix
@@ -1,8 +1,8 @@
 { pkgs, ... }:
 {
   name = "transmission";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ coconnor ];
+  meta = {
+    maintainers = [ ];
   };
 
   nodes.machine =
diff --git a/pkgs/by-name/gu/guvcview/package.nix b/pkgs/by-name/gu/guvcview/package.nix
index af683e34bc54..2457a0b0c224 100644
--- a/pkgs/by-name/gu/guvcview/package.nix
+++ b/pkgs/by-name/gu/guvcview/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple interface for devices supported by the linux UVC driver";
     mainProgram = "guvcview";
     homepage = "https://guvcview.sourceforge.net";
-    maintainers = [ lib.maintainers.coconnor ];
+    maintainers = [ ];
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/ht/htmlunit-driver/package.nix b/pkgs/by-name/ht/htmlunit-driver/package.nix
index 97e3e98a23da..4015a9e5f92a 100644
--- a/pkgs/by-name/ht/htmlunit-driver/package.nix
+++ b/pkgs/by-name/ht/htmlunit-driver/package.nix
@@ -20,9 +20,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://github.com/SeleniumHQ/htmlunit-driver";
     description = "WebDriver server for running Selenium tests on the HtmlUnit headless browser";
-    maintainers = with lib.maintainers; [
-      coconnor
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.asl20;
diff --git a/pkgs/by-name/me/memcached/package.nix b/pkgs/by-name/me/memcached/package.nix
index e0b63e959ece..8da9b0b5c383 100644
--- a/pkgs/by-name/me/memcached/package.nix
+++ b/pkgs/by-name/me/memcached/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Distributed memory object caching system";
     homepage = "http://memcached.org/";
     license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.coconnor ];
+    maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "memcached";
   };
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index 27bc82024cae..9c1f9e310da9 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -155,7 +155,7 @@ let
       description = "Secure and simple password manager for a stress-free online experience";
       license = lib.licenses.unfree;
       mainProgram = "nordpass";
-      maintainers = with lib.maintainers; [ coconnor ];
+      maintainers = [ ];
       platforms = [ "x86_64-linux" ];
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     };
diff --git a/pkgs/by-name/se/selenium-server-standalone/package.nix b/pkgs/by-name/se/selenium-server-standalone/package.nix
index d6c16942ad5f..74157ea73a8f 100644
--- a/pkgs/by-name/se/selenium-server-standalone/package.nix
+++ b/pkgs/by-name/se/selenium-server-standalone/package.nix
@@ -42,9 +42,7 @@ stdenv.mkDerivation rec {
     description = "Selenium Server for remote WebDriver";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      coconnor
-    ];
+    maintainers = [ ];
     mainProgram = "selenium-server";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/tr/traverso/package.nix b/pkgs/by-name/tr/traverso/package.nix
index d17f129eed4f..b7e208ba09a4 100644
--- a/pkgs/by-name/tr/traverso/package.nix
+++ b/pkgs/by-name/tr/traverso/package.nix
@@ -68,6 +68,6 @@ stdenv.mkDerivation {
     ];
     platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAarch64;
-    maintainers = with lib.maintainers; [ coconnor ];
+    maintainers = [ ];
   };
 }
