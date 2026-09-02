From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] ocamlPackages.ocamlformat-mlx: remove unused input odoc
Date: Wed, 02 Sep 2026 05:18:21 +0000
Message-ID: <559002.patch.22efa6dc5fb8@nixpkgs.nixlore.dev>
In-Reply-To: <559002@nixpkgs.nixlore.dev>
References: <559002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559002/commits/22efa6dc5fb80bb0718ef0410e3fbc67df046fc5
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix b/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
index 3eb1840b14a5..4e63c05832f1 100644
--- a/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat-mlx/default.nix
@@ -1,7 +1,6 @@
 {
   buildDunePackage,
   cmdliner,
-  odoc,
   ocamlformat-mlx-lib,
   re,
 }:
@@ -13,7 +12,6 @@ buildDunePackage {
   buildInputs = [
     cmdliner
     re
-    odoc
     ocamlformat-mlx-lib
   ];
 }
