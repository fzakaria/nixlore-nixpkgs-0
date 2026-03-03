From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop milibopp
Date: Tue, 03 Mar 2026 16:38:29 +0000
Message-ID: <496267.patch.dcaa6ca8afb7@nixpkgs.nixlore.dev>
In-Reply-To: <496267@nixpkgs.nixlore.dev>
References: <496267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496267/commits/dcaa6ca8afb7329d663cba63a22a9bfbaecf2004
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                            | 6 ------
 pkgs/by-name/al/alot/package.nix                           | 2 +-
 pkgs/by-name/on/oneshot/package.nix                        | 2 +-
 pkgs/by-name/rt/rtl8761b-firmware/package.nix              | 2 +-
 pkgs/development/python-modules/parsy/default.nix          | 2 +-
 pkgs/development/python-modules/schwifty/default.nix       | 2 +-
 pkgs/development/python-modules/types-dateutil/default.nix | 2 +-
 7 files changed, 6 insertions(+), 12 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index aff362c46d0b..37900728b93a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17511,12 +17511,6 @@
     githubId = 7593028;
     name = "Miles Cranmer";
   };
-  milibopp = {
-    email = "contact@ebopp.de";
-    github = "milibopp";
-    githubId = 3098430;
-    name = "Emilia Bopp";
-  };
   millerjason = {
     email = "mailings-github@millerjason.com";
     github = "millerjason";
diff --git a/pkgs/by-name/al/alot/package.nix b/pkgs/by-name/al/alot/package.nix
index 1651b1bfe8eb..dfeeb5f44633 100644
--- a/pkgs/by-name/al/alot/package.nix
+++ b/pkgs/by-name/al/alot/package.nix
@@ -102,6 +102,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     mainProgram = "alot";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ milibopp ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/on/oneshot/package.nix b/pkgs/by-name/on/oneshot/package.nix
index c62a0ea6906d..1dd056033a3a 100644
--- a/pkgs/by-name/on/oneshot/package.nix
+++ b/pkgs/by-name/on/oneshot/package.nix
@@ -50,7 +50,7 @@ buildGoModule (finalAttrs: {
     description = "First-come first-served single-fire HTTP server";
     homepage = "https://www.oneshot.uno/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ milibopp ];
+    maintainers = [ ];
     mainProgram = "oneshot";
   };
 })
diff --git a/pkgs/by-name/rt/rtl8761b-firmware/package.nix b/pkgs/by-name/rt/rtl8761b-firmware/package.nix
index eb32aa353440..4b572e87d9b7 100644
--- a/pkgs/by-name/rt/rtl8761b-firmware/package.nix
+++ b/pkgs/by-name/rt/rtl8761b-firmware/package.nix
@@ -28,7 +28,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Firmware for Realtek RTL8761b";
     license = lib.licenses.unfreeRedistributableFirmware;
-    maintainers = with lib.maintainers; [ milibopp ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
   };
diff --git a/pkgs/development/python-modules/parsy/default.nix b/pkgs/development/python-modules/parsy/default.nix
index 3f2a031d87c1..ff48697632a0 100644
--- a/pkgs/development/python-modules/parsy/default.nix
+++ b/pkgs/development/python-modules/parsy/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage (finalAttrs: {
     description = "Easy-to-use parser combinators, for parsing in pure Python";
     changelog = "https://github.com/python-parsy/parsy/blob/${finalAttrs.src.tag}/docs/history.rst";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ milibopp ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/schwifty/default.nix b/pkgs/development/python-modules/schwifty/default.nix
index ba5cb0e4ee65..c3a72393460e 100644
--- a/pkgs/development/python-modules/schwifty/default.nix
+++ b/pkgs/development/python-modules/schwifty/default.nix
@@ -59,6 +59,6 @@ buildPythonPackage rec {
     description = "Validate/generate IBANs and BICs";
     homepage = "https://github.com/mdomke/schwifty";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ milibopp ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/types-dateutil/default.nix b/pkgs/development/python-modules/types-dateutil/default.nix
index e5129c0c8907..1cee18032db7 100644
--- a/pkgs/development/python-modules/types-dateutil/default.nix
+++ b/pkgs/development/python-modules/types-dateutil/default.nix
@@ -24,6 +24,6 @@ buildPythonPackage rec {
     description = "Typing stubs for python-dateutil";
     homepage = "https://github.com/python/typeshed";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ milibopp ];
+    maintainers = [ ];
   };
 }
