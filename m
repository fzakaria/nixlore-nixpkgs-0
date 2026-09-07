From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.miou:_0.9.0_=E2=86=92_0.10.0?=
Date: Mon, 07 Sep 2026 18:55:12 +0000
Message-ID: <560989.patch.bd35c1aa4c8c@nixpkgs.nixlore.dev>
In-Reply-To: <560989@nixpkgs.nixlore.dev>
References: <560989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560989/commits/bd35c1aa4c8cf65b9d59af2659662bc4fbb0ff1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/miou/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/miou/default.nix b/pkgs/development/ocaml-modules/miou/default.nix
index e2ccebb620fe..95a73ab3e9d6 100644
--- a/pkgs/development/ocaml-modules/miou/default.nix
+++ b/pkgs/development/ocaml-modules/miou/default.nix
@@ -7,13 +7,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "miou";
-  version = "0.9.0";
+  version = "0.10.0";
 
-  minimalOCamlVersion = "5.1";
+  minimalOCamlVersion = "5.2";
 
   src = fetchurl {
     url = "https://github.com/robur-coop/miou/releases/download/v${finalAttrs.version}/miou-${finalAttrs.version}.tbz";
-    hash = "sha256-/rmbvYOm/zmbXxquCQfP195dVVAzAa3d5etlPMkcOKE=";
+    hash = "sha256-vxlUxvZqydMGs7T5SLGfWdLDJyE6+TDhnZ+8c/E0+hg=";
   };
 
   buildInputs = [ dune-configurator ];
