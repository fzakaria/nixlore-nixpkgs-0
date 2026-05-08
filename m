From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop ewok
Date: Fri, 08 May 2026 20:16:24 +0000
Message-ID: <518176.patch.92f22f1c9be0@nixpkgs.nixlore.dev>
In-Reply-To: <518176@nixpkgs.nixlore.dev>
References: <518176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518176/commits/92f22f1c9be06c8d7bd5857b613b4d1d2304880d
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix           | 6 ------
 pkgs/by-name/ca/carps-cups/package.nix    | 3 +--
 pkgs/by-name/en/enpass/package.nix        | 2 +-
 pkgs/by-name/to/todofi-sh/package.nix     | 2 +-
 pkgs/by-name/xk/xkb-switch-i3/package.nix | 2 +-
 5 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d8c6d8b91849..71a6e836425a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8504,12 +8504,6 @@
     githubId = 92547295;
     email = "evysgarden@protonmail.com";
   };
-  ewok = {
-    email = "ewok@ewok.ru";
-    github = "ewok-old";
-    githubId = 454695;
-    name = "Artur Taranchiev";
-  };
   ewuuwe = {
     email = "ewu.uweq@pm.me";
     github = "EwuUwe";
diff --git a/pkgs/by-name/ca/carps-cups/package.nix b/pkgs/by-name/ca/carps-cups/package.nix
index efed07a5e156..03ac69c97707 100644
--- a/pkgs/by-name/ca/carps-cups/package.nix
+++ b/pkgs/by-name/ca/carps-cups/package.nix
@@ -38,8 +38,7 @@ stdenv.mkDerivation {
     homepage = "https://www.canon.com/";
     license = lib.licenses.gpl3Plus;
     broken = stdenv.hostPlatform.isDarwin;
-    maintainers = with lib.maintainers; [
-      ewok
+    maintainers = [
     ];
   };
 }
diff --git a/pkgs/by-name/en/enpass/package.nix b/pkgs/by-name/en/enpass/package.nix
index 4628e42d3d3f..e0062bab16a7 100644
--- a/pkgs/by-name/en/enpass/package.nix
+++ b/pkgs/by-name/en/enpass/package.nix
@@ -100,7 +100,7 @@ let
         "x86_64-linux"
         "i686-linux"
       ];
-      maintainers = with lib.maintainers; [ ewok ];
+      maintainers = [ ];
     };
 
     nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/by-name/to/todofi-sh/package.nix b/pkgs/by-name/to/todofi-sh/package.nix
index 1a3a0c2b73b4..569856437d86 100644
--- a/pkgs/by-name/to/todofi-sh/package.nix
+++ b/pkgs/by-name/to/todofi-sh/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "todofi.sh";
     homepage = "https://github.com/hugokernel/todofi.sh";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ewok ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/xk/xkb-switch-i3/package.nix b/pkgs/by-name/xk/xkb-switch-i3/package.nix
index 8c9c30807523..53f80b96c65c 100644
--- a/pkgs/by-name/xk/xkb-switch-i3/package.nix
+++ b/pkgs/by-name/xk/xkb-switch-i3/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Switch your X keyboard layouts from the command line(i3 edition)";
     homepage = "https://github.com/Zebradil/xkb-switch-i3";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ewok ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "xkb-switch";
   };
