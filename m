From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocamlformat-mlx-lib: 0.28.1.1 -> 0.28.1.2
Date: Mon, 26 Jan 2026 19:35:51 +0000
Message-ID: <484127.patch.d31968a87d5d@nixpkgs.nixlore.dev>
In-Reply-To: <484127@nixpkgs.nixlore.dev>
References: <484127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484127/commits/d31968a87d5d5119cf79c97d192fae2d6f868630
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix b/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
index 4a20c3721d28..be3c816c4f77 100644
--- a/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
@@ -12,7 +12,6 @@
   menhirLib,
   menhirSdk,
   ocaml-version,
-  ocamlformat-rpc-lib,
   ocp-indent,
   stdio,
   uuseg,
@@ -24,14 +23,14 @@
 }:
 buildDunePackage rec {
   pname = "ocamlformat-mlx-lib";
-  version = "0.28.1.1";
+  version = "0.28.1.2";
   minimalOcamlVersion = "4.08";
 
   src = fetchFromGitHub {
     owner = "ocaml-mlx";
     repo = "ocamlformat-mlx";
     tag = version;
-    hash = "sha256-WmY8H8Ved7/f8gTnOxoogokC0Up4BOBdM0Q6mQmZGvc=";
+    hash = "sha256-IxX8FD7v9evHFTCnTJBtnUMUUTWI34zIifpciuJCuhs=";
   };
 
   propagatedBuildInputs = [
@@ -44,7 +43,6 @@ buildDunePackage rec {
     menhirLib
     menhirSdk
     ocaml-version
-    ocamlformat-rpc-lib
     ocp-indent
     stdio
     uuseg
