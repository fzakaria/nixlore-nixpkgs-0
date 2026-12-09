From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.timm: 1.0.31 -> 1.0.32
Date: Wed, 09 Dec 2026 12:40:41 +0000
Message-ID: <599814.patch.a42967ca6a94@nixpkgs.nixlore.dev>
In-Reply-To: <599814@nixpkgs.nixlore.dev>
References: <599814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599814/commits/a42967ca6a94eb9e0d69fb6a6900e311c6f50604
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/pytorch-image-models/compare/v1.0.31...v1.0.32

Changelog: https://github.com/huggingface/pytorch-image-models/blob/refs/tags/v1.0.32/README.md#whats-new
---
 pkgs/development/python-modules/timm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/timm/default.nix b/pkgs/development/python-modules/timm/default.nix
index 39bc9728cf84..b4b235d3310e 100644
--- a/pkgs/development/python-modules/timm/default.nix
+++ b/pkgs/development/python-modules/timm/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "timm";
-  version = "1.0.31";
+  version = "1.0.32";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "pytorch-image-models";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dbBgwtD4uHxVULKtuWqiX3WQRjPg4gxGfths4tUXZLw=";
+    hash = "sha256-EneVMWgKiDkZdr17owlzTiNxp312HfhXRdIgTKyGHUQ=";
   };
 
   postPatch =
