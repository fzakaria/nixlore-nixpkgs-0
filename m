From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.boto3-stubs: 1.44.20 -> 1.44.21
Date: Thu, 10 Dec 2026 07:41:33 +0000
Message-ID: <600207.patch.2150d7b2e111@nixpkgs.nixlore.dev>
In-Reply-To: <600207@nixpkgs.nixlore.dev>
References: <600207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600207/commits/2150d7b2e1115cac638797f67620ede0be5b0cea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index dff7d0eacba9..d411b4266300 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.20";
+  version = "1.44.21";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-dDsumG2YOz84U+r727vTxxqWLoh/5v7MWOdmUQXJtq0=";
+    hash = "sha256-Run3DSZmSrH/WgvnH2UUVo7O5v4Hjm2wtrtJw214geg=";
   };
 
   build-system = [ setuptools ];
