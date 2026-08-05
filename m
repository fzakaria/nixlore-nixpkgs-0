From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.pysaunum: 0.6.0 -> 0.7.0
Date: Wed, 05 Aug 2026 17:37:50 +0000
Message-ID: <549606.patch.580641ad73e8@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/580641ad73e8b84733f717c0e47356d9c0b8b946
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mettolen/pysaunum/releases/tag/v0.7.0
---
 pkgs/development/python-modules/pysaunum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysaunum/default.nix b/pkgs/development/python-modules/pysaunum/default.nix
index b3b5c32ba3b6..6289cbc495fd 100644
--- a/pkgs/development/python-modules/pysaunum/default.nix
+++ b/pkgs/development/python-modules/pysaunum/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysaunum";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mettolen";
     repo = "pysaunum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pyyiuBJ95bnhsM3X/jPdxepP/S0kx3MVJHwKUPXRBzM=";
+    hash = "sha256-+aPDiUJFg/keWElHfKeE5tbC7mT4HzHHLMggmrT3u2c=";
   };
 
   build-system = [ setuptools ];
