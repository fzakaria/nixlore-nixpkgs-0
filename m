From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/31] python3Packages.boto3-stubs: 1.44.5 -> 1.44.7
Date: Fri, 20 Nov 2026 14:04:29 +0000
Message-ID: <590871.patch.cd0c0991079b@nixpkgs.nixlore.dev>
In-Reply-To: <590871@nixpkgs.nixlore.dev>
References: <590871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590871/commits/cd0c0991079bc76f06414c41156f21dd48da1d86
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index e44dc160467c..d233905e232b 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.5";
+  version = "1.44.7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-bslb4u/t6l9eWdr2CR2t1KulBh8ObDzKDIVkDx+vQ/A=";
+    hash = "sha256-pNVjbt9HruPj65JUKSvLjdoPNdgi8MXWGYf6iLT4Z7E=";
   };
 
   build-system = [ setuptools ];
