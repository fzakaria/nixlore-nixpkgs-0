From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocamlformat-mlx: 0.28.1.2 -> 0.29.0.2
Date: Tue, 07 Jul 2026 20:10:01 +0000
Message-ID: <539367.patch.b140d2badca4@nixpkgs.nixlore.dev>
In-Reply-To: <539367@nixpkgs.nixlore.dev>
References: <539367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539367/commits/b140d2badca436f4aaedb937a6cb49deade03494
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix b/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
index 306e0ddebe31..d7409e90cb67 100644
--- a/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
+++ b/pkgs/development/ocaml-modules/ocamlformat-mlx/lib.nix
@@ -23,13 +23,13 @@
 }:
 buildDunePackage (finalAttrs: {
   pname = "ocamlformat-mlx-lib";
-  version = "0.28.1.2";
+  version = "0.29.0.2";
 
   src = fetchFromGitHub {
     owner = "ocaml-mlx";
     repo = "ocamlformat-mlx";
     tag = finalAttrs.version;
-    hash = "sha256-IxX8FD7v9evHFTCnTJBtnUMUUTWI34zIifpciuJCuhs=";
+    hash = "sha256-Ny9Uwc+rvIHoTfoO8iB9vHwXBJiRuhh8i8xKl9UWZjM=";
   };
 
   propagatedBuildInputs = [
