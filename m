From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] ocamlPackages.ocamlmerlin-mlx: remove unused input odoc
Date: Wed, 02 Sep 2026 05:18:22 +0000
Message-ID: <559002.patch.19d059982da3@nixpkgs.nixlore.dev>
In-Reply-To: <559002@nixpkgs.nixlore.dev>
References: <559002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559002/commits/19d059982da361b99eb16aed11883a7cddc46780
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mlx/ocamlmerlin-mlx.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mlx/ocamlmerlin-mlx.nix b/pkgs/development/ocaml-modules/mlx/ocamlmerlin-mlx.nix
index 18e1d5adee7e..bf901b3fdcd2 100644
--- a/pkgs/development/ocaml-modules/mlx/ocamlmerlin-mlx.nix
+++ b/pkgs/development/ocaml-modules/mlx/ocamlmerlin-mlx.nix
@@ -7,7 +7,6 @@
   cppo,
   csexp,
   menhir,
-  odoc,
 }:
 buildDunePackage {
   pname = "ocamlmerlin-mlx";
@@ -21,7 +20,6 @@ buildDunePackage {
     merlin-lib
     csexp
     menhir
-    odoc
   ];
 
   nativeBuildInputs = [
