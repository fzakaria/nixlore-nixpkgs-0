From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages_latest.mlx: 0.10 -> 0.11
Date: Mon, 12 Jan 2026 19:27:55 +0000
Message-ID: <479451.patch.383f87b23141@nixpkgs.nixlore.dev>
In-Reply-To: <479451@nixpkgs.nixlore.dev>
References: <479451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479451/commits/383f87b2314179b59c160713f2929cee278bdd12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mlx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mlx/default.nix b/pkgs/development/ocaml-modules/mlx/default.nix
index c2cf06545993..aa6b64bd6188 100644
--- a/pkgs/development/ocaml-modules/mlx/default.nix
+++ b/pkgs/development/ocaml-modules/mlx/default.nix
@@ -8,7 +8,7 @@
 
 buildDunePackage rec {
   pname = "mlx";
-  version = "0.10";
+  version = "0.11";
 
   minimalOCamlVersion = "4.14";
 
@@ -16,7 +16,7 @@ buildDunePackage rec {
     owner = "ocaml-mlx";
     repo = "mlx";
     rev = version;
-    hash = "sha256-g2v6U4lubYIVKUkU0j+OwtPxK9tKvleuX+vA4ljJ1bA=";
+    hash = "sha256-6cz/nbFGSxE1minncJujZi14TmM8ctDygJP4rmewYgo=";
   };
 
   buildInputs = [
