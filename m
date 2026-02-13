From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.boto3-stubs: 1.42.47 -> 1.42.48
Date: Fri, 13 Feb 2026 08:13:31 +0000
Message-ID: <490040.patch.d117c4c807ad@nixpkgs.nixlore.dev>
In-Reply-To: <490040@nixpkgs.nixlore.dev>
References: <490040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490040/commits/d117c4c807adac1e6508438147aa08f430de74f8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index f94c7e9b37bd..123ea85ea823 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.42.47";
+  version = "1.42.48";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-z5q4ALtYYhFiZOWfsBWToldR2BondR0B/DrHkfHYmzE=";
+    hash = "sha256-mavymKlexPW+89prYhHAMv4r/303QbtfaucZcw2p95k=";
   };
 
   build-system = [ setuptools ];
