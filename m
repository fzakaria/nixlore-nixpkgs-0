From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] python3Packages.boto3-stubs: 1.44.19 -> 1.44.20
Date: Tue, 08 Dec 2026 07:50:39 +0000
Message-ID: <599102.patch.efa8ae3c8a62@nixpkgs.nixlore.dev>
In-Reply-To: <599102@nixpkgs.nixlore.dev>
References: <599102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599102/commits/efa8ae3c8a6297f36f253881c9f14020dd2640d5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index ad66581aff8a..dff7d0eacba9 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.19";
+  version = "1.44.20";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-ISg6/4Rg1yw6eRJZm6TGvgRbfW+Ziaf0NF3E9wqSuUc=";
+    hash = "sha256-dDsumG2YOz84U+r727vTxxqWLoh/5v7MWOdmUQXJtq0=";
   };
 
   build-system = [ setuptools ];
