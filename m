From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python3Packages.boto3-stubs: 1.43.12 -> 1.43.13
Date: Thu, 21 May 2026 07:36:10 +0000
Message-ID: <522514.patch.c1577cf7854c@nixpkgs.nixlore.dev>
In-Reply-To: <522514@nixpkgs.nixlore.dev>
References: <522514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522514/commits/c1577cf7854c7eb645f40061f0920495e2fed9dd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index d2f1d3e16e6f..25e27be14f48 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.12";
+  version = "1.43.13";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-ht+brXEB5VIyxcQ2tykQMCpZIm8vxtzrsfDpxo5t924=";
+    hash = "sha256-bjAYJbQILdjRIc8qpKx9nGVOm7MzOz/B0QAPTsSnClE=";
   };
 
   build-system = [ setuptools ];
