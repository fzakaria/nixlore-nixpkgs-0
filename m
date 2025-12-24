From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.mlx: 0.10 -> 0.11
Date: Wed, 24 Dec 2025 19:28:41 +0000
Message-ID: <473911.patch.0a146ffb1da5@nixpkgs.nixlore.dev>
In-Reply-To: <473911@nixpkgs.nixlore.dev>
References: <473911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473911/commits/0a146ffb1da55abb6a880b7628a713b9ef300010
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mlx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mlx/default.nix b/pkgs/development/ocaml-modules/mlx/default.nix
index c2cf06545993..2132ca4e1db1 100644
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
+    hash = "sha256-iSMRCh/7fag1SqaNYoWcFhPig7778xEMtGWoSh7K9Ug=";
   };
 
   buildInputs = [
