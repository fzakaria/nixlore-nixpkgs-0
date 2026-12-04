From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove dbohdan
Date: Fri, 04 Dec 2026 17:39:25 +0000
Message-ID: <597585.patch.3d899b20afea@nixpkgs.nixlore.dev>
In-Reply-To: <597585@nixpkgs.nixlore.dev>
References: <597585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597585/commits/3d899b20afeafb71572468f4f2e304d480d71c0a
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an org member, and apparently inactive.
---
 maintainers/maintainer-list.nix     | 6 ------
 pkgs/by-name/ji/jimtcl/package.nix  | 1 -
 pkgs/by-name/s2/s2png/package.nix   | 1 -
 pkgs/by-name/tc/tcl2048/package.nix | 2 +-
 4 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08ab82e12bda..15db8c6e7159 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6971,12 +6971,6 @@
     githubId = 3987560;
     name = "Katalin Rebhan";
   };
-  dbohdan = {
-    email = "dbohdan@dbohdan.com";
-    github = "dbohdan";
-    githubId = 3179832;
-    name = "D. Bohdan";
-  };
   dbreyfogle = {
     email = "dnbyfg@proton.me";
     github = "dbreyfogle";
diff --git a/pkgs/by-name/ji/jimtcl/package.nix b/pkgs/by-name/ji/jimtcl/package.nix
index bb64472872f6..8b816e9135b9 100644
--- a/pkgs/by-name/ji/jimtcl/package.nix
+++ b/pkgs/by-name/ji/jimtcl/package.nix
@@ -80,7 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     mainProgram = "jimsh";
     maintainers = with lib.maintainers; [
-      dbohdan
       fgaz
     ];
   };
diff --git a/pkgs/by-name/s2/s2png/package.nix b/pkgs/by-name/s2/s2png/package.nix
index 3fc87a93f284..5d3dbaadc61a 100644
--- a/pkgs/by-name/s2/s2png/package.nix
+++ b/pkgs/by-name/s2/s2png/package.nix
@@ -24,7 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Store any data in PNG images";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      dbohdan
       kybe236
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/tc/tcl2048/package.nix b/pkgs/by-name/tc/tcl2048/package.nix
index feee27c52896..c7eca67b1e95 100644
--- a/pkgs/by-name/tc/tcl2048/package.nix
+++ b/pkgs/by-name/tc/tcl2048/package.nix
@@ -27,7 +27,7 @@ tcl.mkTclDerivation (finalAttrs: {
     homepage = "https://github.com/dbohdan/2048.tcl";
     description = "Game of 2048 implemented in Tcl";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dbohdan ];
+    maintainers = [ ];
     mainProgram = "2048";
     platforms = lib.platforms.all;
   };
