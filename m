From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ocamlPackages.ocamlnet: remove explicit nettle dependency
Date: Tue, 08 Dec 2026 13:13:54 +0000
Message-ID: <599239.patch.d12c77de3d02@nixpkgs.nixlore.dev>
In-Reply-To: <599239@nixpkgs.nixlore.dev>
References: <599239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599239/commits/d12c77de3d02247e3f5c6e7e97ea3b728c1be482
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
