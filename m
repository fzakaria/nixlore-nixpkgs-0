From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_deriving_variant_string: 1.0.1 -> 1.1.0
Date: Thu, 02 Jul 2026 09:16:08 +0000
Message-ID: <537735.patch.413e183827a4@nixpkgs.nixlore.dev>
In-Reply-To: <537735@nixpkgs.nixlore.dev>
References: <537735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537735/commits/413e183827a40bf244caf4af0a91e05555dd9b88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppx_deriving_variant_string/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix
index c8fe782e271c..59ac33fbfa35 100644
--- a/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_deriving_variant_string/default.nix
@@ -8,11 +8,11 @@
 
 buildDunePackage (finalAttrs: {
   pname = "ppx_deriving_variant_string";
-  version = "1.0.1";
+  version = "1.1.0";
 
   src = fetchurl {
     url = "https://github.com/ahrefs/ppx_deriving_variant_string/releases/download/${finalAttrs.version}/ppx_deriving_variant_string-${finalAttrs.version}.tbz";
-    hash = "sha256-nSU9LEwPOOQuCpNAVQgBGucHuk5wjJ3dDIj708djLwc=";
+    hash = "sha256-24m53iwGHbRfTzxiAN055CJ3zLzZ4Syl2Wi28UDlTBQ=";
   };
 
   propagatedBuildInputs = [
