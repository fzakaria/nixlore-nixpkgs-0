From: "Michael Evans" <michaelgrahamevans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cartridges: 2.12.1 -> 2.13.1
Date: Mon, 23 Mar 2026 17:51:29 +0000
Message-ID: <502742.patch.ea6b0270e057@nixpkgs.nixlore.dev>
In-Reply-To: <502742@nixpkgs.nixlore.dev>
References: <502742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502742/commits/ea6b0270e057bbe419400ba6ae8e23d334025361
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cartridges/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/cartridges/package.nix b/pkgs/by-name/ca/cartridges/package.nix
index 225b92cb0df5..b63677dac4c5 100644
--- a/pkgs/by-name/ca/cartridges/package.nix
+++ b/pkgs/by-name/ca/cartridges/package.nix
@@ -3,7 +3,7 @@
   appstream,
   blueprint-compiler,
   desktop-file-utils,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   glib,
   glib-networking,
   gobject-introspection,
@@ -19,14 +19,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cartridges";
-  version = "2.12.1";
+  version = "2.13.1";
   pyproject = false;
 
-  src = fetchFromGitHub {
-    owner = "kra-mo";
+  src = fetchFromCodeberg {
+    owner = "kramo";
     repo = "cartridges";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pGEh9ugDWjaAjVL8mFUVqU+WFwcpRcstc11ikDxhihI=";
+    hash = "sha256-VWOKsSOEAtngrDx7tJ+notoMBfBuO40Z2x9VTj710+8=";
   };
 
   strictDeps = true;
@@ -83,7 +83,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       You can sort and hide games or download cover art from SteamGridDB.
     '';
     homepage = "https://apps.gnome.org/Cartridges/";
-    changelog = "https://github.com/kra-mo/cartridges/releases/tag/${finalAttrs.version}";
+    changelog = "https://codeberg.org/kramo/cartridges/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     teams = [ lib.teams.gnome-circle ];
     mainProgram = "cartridges";
