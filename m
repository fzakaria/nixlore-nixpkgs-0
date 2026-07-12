From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.swcgeom: 0.21.5 -> 0.21.6
Date: Sun, 12 Jul 2026 20:26:38 +0000
Message-ID: <541185.patch.35a4d8543e3c@nixpkgs.nixlore.dev>
In-Reply-To: <541185@nixpkgs.nixlore.dev>
References: <541185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541185/commits/35a4d8543e3cd6d272f9843555ee6d1e218107c6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/yzx9/swcgeom/releases/tag/v0.21.6
---
 pkgs/development/python-modules/swcgeom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/swcgeom/default.nix b/pkgs/development/python-modules/swcgeom/default.nix
index 623e67674787..d4d87099382a 100644
--- a/pkgs/development/python-modules/swcgeom/default.nix
+++ b/pkgs/development/python-modules/swcgeom/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "swcgeom";
-  version = "0.21.5";
+  version = "0.21.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     owner = "yzx9";
     repo = "swcgeom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QLo2tfoQFuoKee/e/t5l3bUwOtobV57Od9UvAze78FE=";
+    hash = "sha256-Q9YvHHUAYGX3m9jJ+ogTYRrdPaCdrcNY2cNlKK7ThX4=";
   };
 
   build-system = [
