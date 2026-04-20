From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.colombe: 0.12.1 -> 0.13.1
Date: Mon, 20 Apr 2026 19:31:22 +0000
Message-ID: <511845.patch.c191cff400df@nixpkgs.nixlore.dev>
In-Reply-To: <511845@nixpkgs.nixlore.dev>
References: <511845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511845/commits/c191cff400dff659917ee8e85d9d22ef81b2bd40
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/colombe/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/colombe/default.nix b/pkgs/development/ocaml-modules/colombe/default.nix
index 8b67fc6e21d3..01aab505b2c0 100644
--- a/pkgs/development/ocaml-modules/colombe/default.nix
+++ b/pkgs/development/ocaml-modules/colombe/default.nix
@@ -12,14 +12,14 @@
 
 let
   pname = "colombe";
-  version = "0.12.1";
+  version = "0.13.1";
 in
 buildDunePackage {
   inherit pname version;
   minimalOCamlVersion = "4.03";
   src = fetchurl {
     url = "https://github.com/mirage/colombe/releases/download/v${version}/colombe-${version}.tbz";
-    hash = "sha256-6LHsxHUe5zGuNvgcIpJjg17gmx4QrKiO4UDIZcTB2CM=";
+    hash = "sha256-3fWcyj4GNw1qgw9Ggp3lGPKfHPpgerT5+5bmI/CMyQY=";
   };
   propagatedBuildInputs = [
     angstrom
