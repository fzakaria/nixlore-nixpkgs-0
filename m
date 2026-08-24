From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.boto3-stubs: 1.43.81 -> 1.43.82
Date: Mon, 24 Aug 2026 09:34:20 +0000
Message-ID: <556004.patch.ee933dad869b@nixpkgs.nixlore.dev>
In-Reply-To: <556004@nixpkgs.nixlore.dev>
References: <556004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556004/commits/ee933dad869b2a68bdc25bd5a9222df03cedc2c8
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 51fb00adb132..a2d3cb907715 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.81";
+  version = "1.43.82";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-E8luKw5f4LeW/BRhWknhxXQz2zlE8wxILbGbAUhzZfs=";
+    hash = "sha256-8k2JQABvX+FyqItH4TrffzLiqOVMn1TA0VRiN+8Zb48=";
   };
 
   build-system = [ setuptools ];
