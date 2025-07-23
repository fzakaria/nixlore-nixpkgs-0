From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.timm: 1.0.17 -> 1.0.18
Date: Wed, 23 Jul 2025 23:10:08 +0000
Message-ID: <427902.patch.54d0b1dd1b8a@nixpkgs.nixlore.dev>
In-Reply-To: <427902@nixpkgs.nixlore.dev>
References: <427902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427902/commits/54d0b1dd1b8a049c47ba7f225f8a6d1267cdcef2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/pytorch-image-models/compare/refs/tags/v1.0.17...refs/tags/v1.0.18

Changelog: https://github.com/huggingface/pytorch-image-models/blob/v1.0.18/README.md#whats-new
---
 pkgs/development/python-modules/timm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/timm/default.nix b/pkgs/development/python-modules/timm/default.nix
index eca27fbca2d1..11e38f6a74d0 100644
--- a/pkgs/development/python-modules/timm/default.nix
+++ b/pkgs/development/python-modules/timm/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "timm";
-  version = "1.0.17";
+  version = "1.0.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "pytorch-image-models";
     tag = "v${version}";
-    hash = "sha256-NWWKDWcwRrQ2lrNSbkA2xepAoPP7+0G7g7eIjGLZSCw=";
+    hash = "sha256-/48gbsIS0bKbm98vzFKJQ8YD8H9z+iamN5keOYL5Lfk=";
   };
 
   build-system = [ pdm-backend ];
