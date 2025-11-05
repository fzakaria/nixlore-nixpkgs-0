From: "n3rdium" <n3rdium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.pyfastnoisesimd: run nixpkgs-fmt
Date: Wed, 05 Nov 2025 16:03:59 +0000
Message-ID: <458858.patch.3a948bad5c57@nixpkgs.nixlore.dev>
In-Reply-To: <458858@nixpkgs.nixlore.dev>
References: <458858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458858/commits/3a948bad5c57a22f6471f0e16a03519acb7dae95
X-GitHub-Login: N3RDIUM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyfastnoisesimd/default.nix     | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyfastnoisesimd/default.nix b/pkgs/development/python-modules/pyfastnoisesimd/default.nix
index 8a742873b4ce..e9e84047220f 100644
--- a/pkgs/development/python-modules/pyfastnoisesimd/default.nix
+++ b/pkgs/development/python-modules/pyfastnoisesimd/default.nix
@@ -1,9 +1,9 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  numpy,
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, numpy
+,
 }:
 
 buildPythonPackage rec {
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   };
 
   pyproject = true;
-  
+
   build-system = [ setuptools ];
 
   dependencies = [ numpy ];
