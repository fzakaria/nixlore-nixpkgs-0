From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] python313Packages.boto3-stubs: 1.40.70 -> 1.40.71
Date: Wed, 12 Nov 2025 19:40:43 +0000
Message-ID: <461026.patch.a54eddc53bba@nixpkgs.nixlore.dev>
In-Reply-To: <461026@nixpkgs.nixlore.dev>
References: <461026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461026/commits/a54eddc53bba287bf632cbf618e0e8c29d1b99e8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 7bd3ea9e7c80..2a57dfa45bc9 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage rec {
   pname = "boto3-stubs";
-  version = "1.40.70";
+  version = "1.40.71";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit version;
-    hash = "sha256-s3RBeBFPSyE0I5egZtQW+PU7+FmgY2rMet9rMLSPdqM=";
+    hash = "sha256-T5zL/FHq2hOYA/rdeyR6gGvbKumyYmC4dQqpp3bHsaw=";
   };
 
   build-system = [ setuptools ];
