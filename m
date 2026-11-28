From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.boto3-stubs: 1.44.12 -> 1.44.13
Date: Sat, 28 Nov 2026 08:17:45 +0000
Message-ID: <594489.patch.f3d058c23fbc@nixpkgs.nixlore.dev>
In-Reply-To: <594489@nixpkgs.nixlore.dev>
References: <594489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594489/commits/f3d058c23fbce113c8e2b4e469a5488aba69ec20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index fe79c46efaa6..3dc71b123af0 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.12";
+  version = "1.44.13";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-qf9hYYVquSWK2MH6oxEpUaU7Aop7NoWMZSBHw78iAME=";
+    hash = "sha256-d8DFq6dXSSwaK8ucWO+uMqzm+LiiwiNABlh21RFb234=";
   };
 
   build-system = [ setuptools ];
