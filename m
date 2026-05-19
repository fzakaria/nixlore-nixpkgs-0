From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.numericalunits: 1.26 -> 1.28
Date: Tue, 19 May 2026 08:11:10 +0000
Message-ID: <521858.patch.65a5245484ae@nixpkgs.nixlore.dev>
In-Reply-To: <521858@nixpkgs.nixlore.dev>
References: <521858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521858/commits/65a5245484ae5e9f014184a22d40c506dc51b061
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/numericalunits/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/numericalunits/default.nix b/pkgs/development/python-modules/numericalunits/default.nix
index b58fcf9cba67..82aa500fa17b 100644
--- a/pkgs/development/python-modules/numericalunits/default.nix
+++ b/pkgs/development/python-modules/numericalunits/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "numericalunits";
-  version = "1.26";
+  version = "1.28";
   pyproject = true;
 
   # AttributeError: module 'ast' has no attribute 'Num'
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "sbyrnes321";
     repo = "numericalunits";
     tag = "numericalunits-${finalAttrs.version}";
-    hash = "sha256-vPB1r+j+p9n+YLnBjHuk2t+QSr+adEOjyC45QSbeb4M=";
+    hash = "sha256-ep+lkVFdaHxaMeBJimjI55KFsE3OUgrcvXHl//glG70=";
   };
 
   build-system = [
