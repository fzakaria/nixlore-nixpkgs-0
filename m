From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python314Packages.boto3-stubs: 1.42.53 -> 1.42.54
Date: Sat, 21 Feb 2026 08:12:32 +0000
Message-ID: <492694.patch.66344c936916@nixpkgs.nixlore.dev>
In-Reply-To: <492694@nixpkgs.nixlore.dev>
References: <492694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492694/commits/66344c936916bb0add78d7a03fc59fb422b73157
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 527399b5b103..5916ef1d0015 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.42.53";
+  version = "1.42.54";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-mgq92eeRZb607zfFImbyVZkcrzHRW6l4/K57WDdWcBE=";
+    hash = "sha256-FyLqGLkG2KASEqy+IT4LpWboU+M9cwfNTZTnSAiUIUU=";
   };
 
   build-system = [ setuptools ];
