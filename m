From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.ida-domain: 0.5.0 -> 0.5.1
Date: Sat, 05 Sep 2026 00:08:06 +0000
Message-ID: <560048.patch.6f4527d7a12c@nixpkgs.nixlore.dev>
In-Reply-To: <560048@nixpkgs.nixlore.dev>
References: <560048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560048/commits/6f4527d7a12cf09f3498e3af5fc49bec00e9450a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/HexRaysSA/ida-domain/compare/v0.5.0...v0.5.1

Changelog: https://github.com/HexRaysSA/ida-domain/releases/tag/v0.5.1
---
 pkgs/development/python-modules/ida-domain/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ida-domain/default.nix b/pkgs/development/python-modules/ida-domain/default.nix
index 3574a4ee0c93..f23b15c7fcd3 100644
--- a/pkgs/development/python-modules/ida-domain/default.nix
+++ b/pkgs/development/python-modules/ida-domain/default.nix
@@ -3,19 +3,19 @@
   buildPythonPackage,
   fetchFromGitHub,
   graphviz,
+  hatchling,
   idapro,
   nix-update-script,
   packaging,
   pytest-cov-stub,
   pytestCheckHook,
-  setuptools,
   typing-extensions,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "ida-domain";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -24,10 +24,10 @@ buildPythonPackage (finalAttrs: {
     owner = "HexRaysSA";
     repo = "ida-domain";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oa3VQgWDEr4tPQ166EugfS7QrW1DlRb/hwypwKP+Xv4=";
+    hash = "sha256-vlVJnRaRNMelQ3w1SgCDvtIQJKBuULLOqKKdAvDK2y4=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   dependencies = [
     idapro
