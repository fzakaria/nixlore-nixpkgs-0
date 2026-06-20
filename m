From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove f4814n
Date: Sat, 20 Jun 2026 20:17:39 +0000
Message-ID: <533713.patch.a08d0192d83b@nixpkgs.nixlore.dev>
In-Reply-To: <533713@nixpkgs.nixlore.dev>
References: <533713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533713/commits/a08d0192d83b0cacad1e178b508885a554b57b3b
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                | 6 ------
 nixos/modules/services/games/quake3-server.nix | 2 --
 pkgs/by-name/ra/razergenie/package.nix         | 4 +---
 pkgs/by-name/rc/rcon/package.nix               | 2 +-
 4 files changed, 2 insertions(+), 12 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3b887d7d83a8..f9188df8acf7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8648,12 +8648,6 @@
     github = "f2k1de";
     githubId = 11199213;
   };
-  f4814n = {
-    email = "me@f4814n.de";
-    github = "f4814";
-    githubId = 11909469;
-    name = "Fabian Geiselhart";
-  };
   f4z3r = {
     email = "f4z3r-github@pm.me";
     name = "Jakob Beckmann";
diff --git a/nixos/modules/services/games/quake3-server.nix b/nixos/modules/services/games/quake3-server.nix
index 9a94ce2293db..43aad73a4b04 100644
--- a/nixos/modules/services/games/quake3-server.nix
+++ b/nixos/modules/services/games/quake3-server.nix
@@ -127,6 +127,4 @@ in
         };
       };
     };
-
-  meta.maintainers = with lib.maintainers; [ f4814n ];
 }
diff --git a/pkgs/by-name/ra/razergenie/package.nix b/pkgs/by-name/ra/razergenie/package.nix
index 0e5f5ad38ca8..6104d7eeb5a1 100644
--- a/pkgs/by-name/ra/razergenie/package.nix
+++ b/pkgs/by-name/ra/razergenie/package.nix
@@ -74,9 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Qt application for configuring your Razer devices under GNU/Linux";
     mainProgram = "razergenie";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      f4814n
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/rc/rcon/package.nix b/pkgs/by-name/rc/rcon/package.nix
index 2ac7ad475d0d..c19772fe4d8c 100644
--- a/pkgs/by-name/rc/rcon/package.nix
+++ b/pkgs/by-name/rc/rcon/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/n0la/rcon";
     description = "Source RCON client for command line";
-    maintainers = with lib.maintainers; [ f4814n ];
+    maintainers = [ ];
     platforms = with lib.platforms; linux ++ darwin;
     license = lib.licenses.bsd2;
     mainProgram = "rcon";
