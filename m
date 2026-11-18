From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] python3Packages.boto3-stubs: 1.44.4 -> 1.44.5
Date: Wed, 18 Nov 2026 08:20:15 +0000
Message-ID: <589811.patch.5f8f0612fa85@nixpkgs.nixlore.dev>
In-Reply-To: <589811@nixpkgs.nixlore.dev>
References: <589811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589811/commits/5f8f0612fa85f61e04f0b9540477fa4a3a7fb532
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index b33393db3bce..e44dc160467c 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.4";
+  version = "1.44.5";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-ICmRBszJezvQextkFWVHN3YxD/tKMltSbbdoK1BQ944=";
+    hash = "sha256-bslb4u/t6l9eWdr2CR2t1KulBh8ObDzKDIVkDx+vQ/A=";
   };
 
   build-system = [ setuptools ];
