From: "Alexander Salas Bastidas" <a.salas@ieee.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] netlist2svg: fix nixpkgs-vet and treefmt issues
Date: Tue, 16 Jun 2026 05:16:58 +0000
Message-ID: <532190.patch.c87c50b426ee@nixpkgs.nixlore.dev>
In-Reply-To: <532190@nixpkgs.nixlore.dev>
References: <532190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532190/commits/c87c50b426ee49e63a28fe158284e9280020e54d
X-GitHub-Login: ajsb85
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netlist2svg/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/netlist2svg/package.nix b/pkgs/by-name/ne/netlist2svg/package.nix
index 75a271d4ce99..6e67a583a185 100644
--- a/pkgs/by-name/ne/netlist2svg/package.nix
+++ b/pkgs/by-name/ne/netlist2svg/package.nix
@@ -20,6 +20,8 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-dmK6SeiG+QgpA8IVZ6xiRoIRF1Zair3XeBOQCvjhwAE=";
 
+  __structuredAttrs = true;
+
   dontNpmBuild = true;
 
   doCheck = true;
@@ -52,6 +54,6 @@ buildNpmPackage rec {
     description = "Draw SVG digital circuits schematics from yosys JSON netlists";
     homepage = "https://github.com/ajsb85/netlist2svg";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = [ ];
   };
 }
