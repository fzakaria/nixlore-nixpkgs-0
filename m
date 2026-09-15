From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.daft: 0.7.24 -> 0.7.25
Date: Tue, 15 Sep 2026 08:08:08 +0000
Message-ID: <563505.patch.8567986e99fb@nixpkgs.nixlore.dev>
In-Reply-To: <563505@nixpkgs.nixlore.dev>
References: <563505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563505/commits/8567986e99fbc737d110b3ba49fd384597b92e60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daft/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/daft/default.nix b/pkgs/development/python-modules/daft/default.nix
index 2917c3a146fa..cec8eaf178e0 100644
--- a/pkgs/development/python-modules/daft/default.nix
+++ b/pkgs/development/python-modules/daft/default.nix
@@ -14,7 +14,6 @@
   nasm,
 
   # dependencies
-  fsspec,
   packaging,
   pyarrow,
   tqdm,
@@ -79,7 +78,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "daft";
-  version = "0.7.24";
+  version = "0.7.25";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -87,7 +86,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Eventual-Inc";
     repo = "Daft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HCqkeN9kmQTvzlPlweeE1nYPf2YjLep2RUUIFRXlGGw=";
+    hash = "sha256-XVtMB+fZ1zbFoStwlZmmam3/t8eD7vRop+7YlNhuLhs=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -143,11 +142,9 @@ buildPythonPackage (finalAttrs: {
   };
 
   pythonRelaxDeps = [
-    "fsspec"
     "tqdm"
   ];
   dependencies = [
-    fsspec
     packaging
     pyarrow
     tqdm
