From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.executorch: 1.0.0 -> 1.0.1
Date: Fri, 12 Dec 2025 09:15:31 +0000
Message-ID: <470099.patch.be6f7cad946e@nixpkgs.nixlore.dev>
In-Reply-To: <470099@nixpkgs.nixlore.dev>
References: <470099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470099/commits/be6f7cad946ecbaf70f2355cadd50359e3f99c5d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/executorch/compare/v1.0.0...v1.0.1

Changelog: https://github.com/pytorch/executorch/releases/tag/v1.0.1
---
 pkgs/development/python-modules/executorch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/executorch/default.nix b/pkgs/development/python-modules/executorch/default.nix
index 6e720ce1a243..f75dd5dae36d 100644
--- a/pkgs/development/python-modules/executorch/default.nix
+++ b/pkgs/development/python-modules/executorch/default.nix
@@ -48,7 +48,7 @@
 }:
 buildPythonPackage rec {
   pname = "executorch";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -61,7 +61,7 @@ buildPythonPackage rec {
     name = "executorch";
 
     fetchSubmodules = true;
-    hash = "sha256-WirvB+Tjh7HQK3m41/5xr8VThJAk+Cw7+cQAusWUCFM=";
+    hash = "sha256-h+nmipFDO/cdPTQXrjM5EkH//wHKBAvlDIp6SBbGN/8=";
   };
   # src = /home/gaetan/nix/nixpkgs-packages/executorch;
 
