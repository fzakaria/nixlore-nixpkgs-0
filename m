From: "Yuri Albuquerque" <yuridenommus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mlx: 0.9 -> 0.10
Date: Mon, 18 Aug 2025 16:23:42 +0000
Message-ID: <434757.patch.14daf5ac8dd7@nixpkgs.nixlore.dev>
In-Reply-To: <434757@nixpkgs.nixlore.dev>
References: <434757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434757/commits/14daf5ac8dd7a2559e9aa88d5d3b52503507a22c
X-GitHub-Login: Denommus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mlx/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mlx/default.nix b/pkgs/development/ocaml-modules/mlx/default.nix
index 830938e70330..1b56cb381a9b 100644
--- a/pkgs/development/ocaml-modules/mlx/default.nix
+++ b/pkgs/development/ocaml-modules/mlx/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   fetchFromGitHub,
-  fetchpatch,
   buildDunePackage,
   ppxlib,
   menhir,
@@ -9,7 +8,7 @@
 
 buildDunePackage rec {
   pname = "mlx";
-  version = "0.9";
+  version = "0.10";
 
   minimalOCamlVersion = "4.14";
 
@@ -17,16 +16,9 @@ buildDunePackage rec {
     owner = "ocaml-mlx";
     repo = "mlx";
     rev = version;
-    hash = "sha256-3hPtyBKD2dp4UJBykOudW6KR2KXPnBuDnuJ1UNLpAp0=";
+    hash = "sha256-g2v6U4lubYIVKUkU0j+OwtPxK9tKvleuX+vA4ljJ1bA=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/ocaml-mlx/mlx/commit/01771e2a8b45f4f70cfd93533af2af9ed4a28a7e.patch";
-      hash = "sha256-czA2sIORmunIeaHn7kpcuv0y97uJhe6aUEMj/QHEag4=";
-    })
-  ];
-
   buildInputs = [
     ppxlib
     menhir
