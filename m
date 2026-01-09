From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.numba: 0.62.0 -> 0.63.1
Date: Fri, 09 Jan 2026 05:30:55 +0000
Message-ID: <478299.patch.524aedb4d9ca@nixpkgs.nixlore.dev>
In-Reply-To: <478299@nixpkgs.nixlore.dev>
References: <478299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478299/commits/524aedb4d9cabf91a3840fd6826fdfe8cb1ce050
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/numba/numba/compare/0.62.0...0.63.1

Changelog: https://numba.readthedocs.io/en/0.63.1/release/0.63.1-notes.html
---
 pkgs/development/python-modules/numba/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 81528b752c37..32c45c2f56c0 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -33,7 +33,7 @@ let
   cudatoolkit = cudaPackages.cuda_nvcc;
 in
 buildPythonPackage rec {
-  version = "0.62.0";
+  version = "0.63.1";
   pname = "numba";
   pyproject = true;
 
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     postFetch = ''
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${src.tag})"/' $out/numba/_version.py
     '';
-    hash = "sha256-y/mvmzMwTHc/tWg4WFqFJOThbFiIF71OHLvtztkT+hE=";
+    hash = "sha256-M7Hdc1Qakclz7i/HujBUqVEWFsHj9ZGQDzb8Ze9AztA=";
   };
 
   postPatch = ''
