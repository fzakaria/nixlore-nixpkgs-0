From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/44] python3Packages.boto3-stubs: 1.43.50 -> 1.43.51
Date: Fri, 17 Jul 2026 07:50:32 +0000
Message-ID: <542846.patch.a90e68dec006@nixpkgs.nixlore.dev>
In-Reply-To: <542846@nixpkgs.nixlore.dev>
References: <542846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542846/commits/a90e68dec006030b93d8e66561a9d9400e37ac10
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index c7d00e46ead2..c35ff9e19ead 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.50";
+  version = "1.43.51";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-UXj6uOCivbKJI31URt/DPE8K9a2F7Jxgh6sSFo8VlzA=";
+    hash = "sha256-Vhd9FJ+RjvLK84F2th4oZABEgVLHDwilBhbFluioUds=";
   };
 
   build-system = [ setuptools ];
