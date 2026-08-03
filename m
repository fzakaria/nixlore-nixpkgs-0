From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.numericalunits: 1.26 -> 1.28
Date: Mon, 03 Aug 2026 06:36:57 +0000
Message-ID: <548698.patch.1627846afbad@nixpkgs.nixlore.dev>
In-Reply-To: <548698@nixpkgs.nixlore.dev>
References: <548698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548698/commits/1627846afbadaf4ccc8579938a6822273d17c3b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sbyrnes321/numericalunits/compare/numericalunits-1.26...numericalunits-1.28
---
 pkgs/development/python-modules/numericalunits/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/numericalunits/default.nix b/pkgs/development/python-modules/numericalunits/default.nix
index b848048f1549..12d91d726672 100644
--- a/pkgs/development/python-modules/numericalunits/default.nix
+++ b/pkgs/development/python-modules/numericalunits/default.nix
@@ -9,17 +9,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "numericalunits";
-  version = "1.26";
+  version = "1.28";
   pyproject = true;
 
-  # AttributeError: module 'ast' has no attribute 'Num'
-  disabled = pythonAtLeast "3.14";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "sbyrnes321";
     repo = "numericalunits";
     tag = "numericalunits-${finalAttrs.version}";
-    hash = "sha256-vPB1r+j+p9n+YLnBjHuk2t+QSr+adEOjyC45QSbeb4M=";
+    hash = "sha256-ep+lkVFdaHxaMeBJimjI55KFsE3OUgrcvXHl//glG70=";
   };
 
   build-system = [
