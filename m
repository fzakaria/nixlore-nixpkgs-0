From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cdcs: 0.2.6 -> 0.2.7
Date: Sat, 15 Aug 2026 09:47:27 +0000
Message-ID: <552932.patch.ac05c37a4709@nixpkgs.nixlore.dev>
In-Reply-To: <552932@nixpkgs.nixlore.dev>
References: <552932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552932/commits/ac05c37a4709c987d3d255c68c8300a1f82305ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/usnistgov/pycdcs/compare/v0.2.6...v0.2.7

Changelog: https://github.com/usnistgov/pycdcs/releases/tag/v0.2.7
---
 pkgs/development/python-modules/cdcs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cdcs/default.nix b/pkgs/development/python-modules/cdcs/default.nix
index 50f4ccc1b5c4..6b2608e0d8d5 100644
--- a/pkgs/development/python-modules/cdcs/default.nix
+++ b/pkgs/development/python-modules/cdcs/default.nix
@@ -8,23 +8,23 @@
   pytestCheckHook,
   requests,
   responses,
-  setuptools,
   tqdm,
+  uv-build,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "cdcs";
-  version = "0.2.6";
+  version = "0.2.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "usnistgov";
     repo = "pycdcs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P6fFL9yqnVbeUNBejnTcFowcf9xZP6XwheHwNUZKKlM=";
+    hash = "sha256-UpPoTdcDDCmombeScFgjsFX+//Yfnn+ClDwYsZh0dxI=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ uv-build ];
 
   dependencies = [
     ipython
