From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.{matrix,mosaic,toffee}:_0.2.0_?= =?utf-8?q?=E2=86=92_0.3.0?=
Date: Thu, 19 Nov 2026 11:37:18 +0000
Message-ID: <590396.patch.6a31ea5a04ff@nixpkgs.nixlore.dev>
In-Reply-To: <590396@nixpkgs.nixlore.dev>
References: <590396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590396/commits/6a31ea5a04ff6e70a39efee2da09dde6dc6e57c5
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mosaic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mosaic/default.nix b/pkgs/development/ocaml-modules/mosaic/default.nix
index 12861f580149..748f53940cf7 100644
--- a/pkgs/development/ocaml-modules/mosaic/default.nix
+++ b/pkgs/development/ocaml-modules/mosaic/default.nix
@@ -14,11 +14,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "mosaic";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchzip {
     url = "https://github.com/invariant-hq/mosaic/releases/download/${finalAttrs.version}/mosaic-${finalAttrs.version}.tbz";
-    hash = "sha256-HiOjNCNIFXkQHAQ8d3XZadg95nE231B+4pGVUX3ysUU=";
+    hash = "sha256-2Fclww3eUpm/jqyq1S8Q7Di1/HFxD+AB69RZF5MTeo8=";
   };
 
   minimalOCamlVersion = "5.4";
