From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.camlp5: 8.05.03 -> 8.05.04
Date: Tue, 17 Nov 2026 00:49:26 +0000
Message-ID: <589263.patch.66f472e44349@nixpkgs.nixlore.dev>
In-Reply-To: <589263@nixpkgs.nixlore.dev>
References: <589263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589263/commits/66f472e4434912f60eba85652512704e650e9e36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/camlp5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/ocaml/camlp5/default.nix b/pkgs/development/tools/ocaml/camlp5/default.nix
index 283d94fe9f8d..d489a9e4c68a 100644
--- a/pkgs/development/tools/ocaml/camlp5/default.nix
+++ b/pkgs/development/tools/ocaml/camlp5/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (
   in
   {
 
-    version = if lib.versionAtLeast ocaml.version "4.12" && !legacy then "8.05.03" else "7.14";
+    version = if lib.versionAtLeast ocaml.version "4.12" && !legacy then "8.05.04" else "7.14";
 
     pname = "ocaml${ocaml.version}-camlp5";
 
@@ -36,7 +36,7 @@ stdenv.mkDerivation (
           "rel${builtins.replaceStrings [ "." ] [ "" ] finalAttrs.version}";
       hash =
         {
-          "8.05.03" = "sha256-NzlNX5AYP/BgDowQj65aZUlGrJACrV05GUUIblxRdu0=";
+          "8.05.04" = "sha256-Jen8Mlg8g90hzhFrI6dHOWeC7KVIaWUZy8y9Cmal1hE=";
           "8.03.2" = "sha256-nz+VfGR/6FdBvMzPPpVpviAXXBWNqM3Ora96Yzx964o=";
           "7.14" = "sha256-/ORtS0uc/GN+g3y6N5ftjL4OBSqV6iswLRbfpeNCprU=";
         }
