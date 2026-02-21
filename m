From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python314Packages.boto3-stubs: 1.42.52 -> 1.42.53
Date: Sat, 21 Feb 2026 08:12:27 +0000
Message-ID: <492694.patch.5562693625f5@nixpkgs.nixlore.dev>
In-Reply-To: <492694@nixpkgs.nixlore.dev>
References: <492694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492694/commits/5562693625f590a943afb29b5498685f9987e3ca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 8e8e04295fbd..527399b5b103 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.42.52";
+  version = "1.42.53";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-oZm8jRNncQ0aeHDT6Bzv2IYPrrWNMrO40Uy8cG0TKX8=";
+    hash = "sha256-mgq92eeRZb607zfFImbyVZkcrzHRW6l4/K57WDdWcBE=";
   };
 
   build-system = [ setuptools ];
