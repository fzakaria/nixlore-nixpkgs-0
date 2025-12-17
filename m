From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] babeld, nixos/babeld: remove hexa from maintainers
Date: Wed, 17 Dec 2025 14:48:34 +0000
Message-ID: <471686.patch.6ede2df1dc25@nixpkgs.nixlore.dev>
In-Reply-To: <471686@nixpkgs.nixlore.dev>
References: <471686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471686/commits/6ede2df1dc2547ac877a07fb08c70d0ea3b119f6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/babeld.nix | 2 --
 pkgs/by-name/ba/babeld/package.nix           | 1 -
 2 files changed, 3 deletions(-)

diff --git a/nixos/modules/services/networking/babeld.nix b/nixos/modules/services/networking/babeld.nix
index 7e007415acf8..97c0a16f7e14 100644
--- a/nixos/modules/services/networking/babeld.nix
+++ b/nixos/modules/services/networking/babeld.nix
@@ -41,8 +41,6 @@ in
 
 {
 
-  meta.maintainers = with lib.maintainers; [ hexa ];
-
   ###### interface
 
   options = {
diff --git a/pkgs/by-name/ba/babeld/package.nix b/pkgs/by-name/ba/babeld/package.nix
index 5756a3a9a1e6..c5cda732dc51 100644
--- a/pkgs/by-name/ba/babeld/package.nix
+++ b/pkgs/by-name/ba/babeld/package.nix
@@ -30,7 +30,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.irif.fr/~jch/software/babel/";
     description = "Loop-avoiding distance-vector routing protocol";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hexa ];
     platforms = lib.platforms.linux;
     mainProgram = "babeld";
   };
