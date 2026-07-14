From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] python3Packages.boto3-stubs: 1.43.47 -> 1.43.49
Date: Tue, 14 Jul 2026 09:18:40 +0000
Message-ID: <541739.patch.37aa083458d3@nixpkgs.nixlore.dev>
In-Reply-To: <541739@nixpkgs.nixlore.dev>
References: <541739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541739/commits/37aa083458d301d50d0112860319647ac0c81269
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index d6ce9e1225eb..ec56c340b2fe 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.47";
+  version = "1.43.49";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-MrFqvlVT8x3UPlEBPJJW/qcMnTP3ySqG4AL8J1uHaAc=";
+    hash = "sha256-A6jQK8hBfMl0stRkIScrU3APw0H7EENbgEuEi0jKM1c=";
   };
 
   build-system = [ setuptools ];
