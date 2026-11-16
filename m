From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ml-dtypes: 0.6.0 -> 0.7.0
Date: Mon, 16 Nov 2026 16:58:26 +0000
Message-ID: <589094.patch.609b3aa6e868@nixpkgs.nixlore.dev>
In-Reply-To: <589094@nixpkgs.nixlore.dev>
References: <589094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589094/commits/609b3aa6e868866fda998643f543ae60effb66f7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jax-ml/ml_dtypes/compare/v0.6.0...v0.7.0

Changelog: https://github.com/jax-ml/ml_dtypes/releases/tag/v0.7.0
---
 pkgs/development/python-modules/ml-dtypes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
index ef12b0efc584..a4d8183bbd28 100644
--- a/pkgs/development/python-modules/ml-dtypes/default.nix
+++ b/pkgs/development/python-modules/ml-dtypes/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ml-dtypes";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
     # the attempts to use the nixpkgs packaged eigen dependency have failed.
     # Hence, we rely on the bundled eigen library.
     fetchSubmodules = true;
-    hash = "sha256-NvsZrSiXfJMEVdpxBD3JmyAy5inEKSZVeLvI7YiGBy0=";
+    hash = "sha256-J2FoIhMO4dxcD/cnyv3mJ6oAGU75D5OtRNiiJZ9xXi4=";
   };
 
   build-system = [
