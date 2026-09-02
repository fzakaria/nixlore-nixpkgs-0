From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] ocamlPackages.ocamlformat-mlx-lib: remove unused input odoc
Date: Wed, 02 Sep 2026 05:18:20 +0000
Message-ID: <559002.patch.cc76df272916@nixpkgs.nixlore.dev>
In-Reply-To: <559002@nixpkgs.nixlore.dev>
References: <559002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559002/commits/cc76df272916cf7a350f3a5837653104e1ab8ba0
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix b/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
index 67edf4f8e63e..306e0ddebe31 100644
--- a/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
@@ -20,7 +20,6 @@
   astring,
   result,
   camlp-streams,
-  odoc,
 }:
 buildDunePackage (finalAttrs: {
   pname = "ocamlformat-mlx-lib";
@@ -51,7 +50,6 @@ buildDunePackage (finalAttrs: {
     astring
     result
     camlp-streams
-    odoc
   ];
 
   nativeBuildInputs = [
