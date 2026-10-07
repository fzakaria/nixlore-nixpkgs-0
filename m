From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python3Packages.ouman-eh-800-api: 1.0.0 -> 1.1.0
Date: Wed, 07 Oct 2026 16:29:40 +0000
Message-ID: <571402.patch.b2c495e27641@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/b2c495e27641a41dd66fcff142ee4c3ccb3cdb53
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Markus98/ouman-eh-800-api/releases/tag/v1.1.0
---
 .../development/python-modules/ouman-eh-800-api/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ouman-eh-800-api/default.nix b/pkgs/development/python-modules/ouman-eh-800-api/default.nix
index 05e87357b57c..95f65236398a 100644
--- a/pkgs/development/python-modules/ouman-eh-800-api/default.nix
+++ b/pkgs/development/python-modules/ouman-eh-800-api/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ouman-eh-800-api";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -22,12 +22,12 @@ buildPythonPackage (finalAttrs: {
     owner = "Markus98";
     repo = "ouman-eh-800-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lY6aC2d31M4I5O1J9vIBH83MMiJ941cMixTsGP5I0OM=";
+    hash = "sha256-NJvUNEhMreUNbeLhaYwSaAzCR9Ryj3vrZc838nRZoCs=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.21,<0.10.0" "uv_build"
+      --replace-fail "uv_build>=0.10.9,<0.11.0" "uv_build"
   '';
 
   build-system = [ uv-build ];
