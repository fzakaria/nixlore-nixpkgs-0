From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytorch-tokenizers: 1.4.1 -> 1.5.0
Date: Wed, 16 Sep 2026 16:36:32 +0000
Message-ID: <563959.patch.10d3cb212a0e@nixpkgs.nixlore.dev>
In-Reply-To: <563959@nixpkgs.nixlore.dev>
References: <563959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563959/commits/10d3cb212a0edee6cd00215bb6f46ccccfb63fd9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/meta-pytorch/tokenizers/compare/v1.4.1...v1.5.0

Changelog: https://github.com/meta-pytorch/tokenizers/releases/tag/v1.5.0
---
 .../development/python-modules/pytorch-tokenizers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytorch-tokenizers/default.nix b/pkgs/development/python-modules/pytorch-tokenizers/default.nix
index eb7a0a1b7695..0ef52c0333ad 100644
--- a/pkgs/development/python-modules/pytorch-tokenizers/default.nix
+++ b/pkgs/development/python-modules/pytorch-tokenizers/default.nix
@@ -30,7 +30,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "pytorch-tokenizers";
-  version = "1.4.1";
+  version = "1.5.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     repo = "tokenizers";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-r/o8+hyFoL01zuymgYED17yQHWwYgSxN2+Q8hnWeDYo=";
+    hash = "sha256-cEt+1n4ORgixipx14vCuFBYDSeaDF0UupITlihLxsew=";
   };
 
   patches = [
