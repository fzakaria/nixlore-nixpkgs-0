From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pylance: 0.39.0 -> 1.0.0
Date: Fri, 12 Dec 2025 21:35:15 +0000
Message-ID: <470252.patch.933789df7550@nixpkgs.nixlore.dev>
In-Reply-To: <470252@nixpkgs.nixlore.dev>
References: <470252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470252/commits/933789df7550ff915920e08a0ed763e5c7ae9c51
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lancedb/lance/compare/v0.39.0...v1.0.0

Changelog: https://github.com/lancedb/lance/releases/tag/v1.0.0
---
 pkgs/development/python-modules/pylance/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
index 08d47fda0d57..266c5ca35406 100644
--- a/pkgs/development/python-modules/pylance/default.nix
+++ b/pkgs/development/python-modules/pylance/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "pylance";
-  version = "0.39.0";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lancedb";
     repo = "lance";
     tag = "v${version}";
-    hash = "sha256-e0ZpuC0ezk+ZwmCrWkdD2MnCvnjHVVPsN01JWUNyPf4=";
+    hash = "sha256-SPvJHa8oVgydWSvTR7RWF3ojKmz4BOJgo1fiwjCtYLU=";
   };
 
   sourceRoot = "${src.name}/python";
@@ -52,7 +52,7 @@ buildPythonPackage rec {
       src
       sourceRoot
       ;
-    hash = "sha256-bvnmlUSnZolwesGtIrWve0a8yQXeYDuaP7mCh3KDd5U=";
+    hash = "sha256-dPfj8Zd5+pW4Xe6IFaOcvcJdzcuC6qURSNJRcbceoHg=";
   };
 
   nativeBuildInputs = [
@@ -144,6 +144,8 @@ buildPythonPackage rec {
     "test_multiprocess_loading"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Python wrapper for Lance columnar format";
     homepage = "https://github.com/lancedb/lance";
