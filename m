From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.brr: 0.0.8 -> 0.0.9
Date: Wed, 09 Sep 2026 12:50:59 +0000
Message-ID: <561595.patch.741d9aa775fa@nixpkgs.nixlore.dev>
In-Reply-To: <561595@nixpkgs.nixlore.dev>
References: <561595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561595/commits/741d9aa775fa02e1fd42a8c6ffcee459a92751a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/brr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/brr/default.nix b/pkgs/development/ocaml-modules/brr/default.nix
index d16508db6303..9fce0b33f8f4 100644
--- a/pkgs/development/ocaml-modules/brr/default.nix
+++ b/pkgs/development/ocaml-modules/brr/default.nix
@@ -12,10 +12,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-brr";
-  version = "0.0.8";
+  version = "0.0.9";
   src = fetchurl {
     url = "https://erratique.ch/software/brr/releases/brr-${finalAttrs.version}.tbz";
-    hash = "sha256-g4ROHy9rHlaEFi5+euyRuEKK5HwKJWPmFkdvFhdIYgg=";
+    hash = "sha256-Zuh+DRpGxB8DxrLnLyf8Ok+YJDQwWiaI59HlZKdD4Jk=";
   };
   buildInputs = [
     ocaml
