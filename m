From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/51] ocamlPackages.ocamlnet: remove explicit nettle dependency
Date: Mon, 07 Dec 2026 22:57:54 +0000
Message-ID: <598990.patch.0cf29e36d128@nixpkgs.nixlore.dev>
In-Reply-To: <598990@nixpkgs.nixlore.dev>
References: <598990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598990/commits/0cf29e36d1288be45511d69389f9e6ecb5a4c7ca
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocamlnet/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocamlnet/default.nix b/pkgs/development/ocaml-modules/ocamlnet/default.nix
index 59caa6efa31c..65ebb1a0dfbb 100644
--- a/pkgs/development/ocaml-modules/ocamlnet/default.nix
+++ b/pkgs/development/ocaml-modules/ocamlnet/default.nix
@@ -9,7 +9,6 @@
   findlib,
   camlzip,
   gnutls,
-  nettle,
 }:
 
 stdenv.mkDerivation rec {
@@ -31,7 +30,6 @@ stdenv.mkDerivation rec {
     ncurses
     camlzip
     gnutls
-    nettle
   ];
 
   strictDeps = true;
