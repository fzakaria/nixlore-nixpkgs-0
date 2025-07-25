From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_stac-validator:_3.6.0_=E2=86=92_3.10.0?=
Date: Fri, 25 Jul 2025 21:13:08 +0000
Message-ID: <428451.patch.99c9d5c79388@nixpkgs.nixlore.dev>
In-Reply-To: <428451@nixpkgs.nixlore.dev>
References: <428451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428451/commits/99c9d5c79388d38e3d9d1f806e8a2cc5c4118d8d
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stac-validator/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stac-validator/package.nix b/pkgs/by-name/st/stac-validator/package.nix
index 97a6cc7dfa3c..201596f7bacb 100644
--- a/pkgs/by-name/st/stac-validator/package.nix
+++ b/pkgs/by-name/st/stac-validator/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonPackage rec {
   pname = "stac-validator";
-  version = "3.6.0";
+  version = "3.10.0";
   pyproject = true;
   disabled = python3Packages.pythonOlder "3.8";
 
@@ -14,7 +14,7 @@ python3Packages.buildPythonPackage rec {
     owner = "stac-utils";
     repo = "stac-validator";
     tag = "v${version}";
-    hash = "sha256-j29Bo8n+/85fzJtif0eWYxDP86k9n4Osl9/piWmTxSs=";
+    hash = "sha256-diaiF2wJyS/1DuUwPkdMyqpMfvKWvTnRo2H4O7FxYBM=";
   };
 
   build-system = [ python3Packages.setuptools ];
@@ -26,6 +26,7 @@ python3Packages.buildPythonPackage rec {
   dependencies = with python3Packages; [
     click
     jsonschema
+    pyyaml
     requests
   ];
 
