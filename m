From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] python3Packages.boto3-stubs: 1.43.119 -> 1.43.121
Date: Thu, 29 Oct 2026 19:47:49 +0000
Message-ID: <580653.patch.df0e57fca419@nixpkgs.nixlore.dev>
In-Reply-To: <580653@nixpkgs.nixlore.dev>
References: <580653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580653/commits/df0e57fca419f46a7c37487ab30682a6f90186eb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 57dbcd8cb93a..a3064482d23f 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.119";
+  version = "1.43.121";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-VzTlw2SW1qQcn/okf66D7OXhSx2jMiKGFIKXT19n5I8=";
+    hash = "sha256-gU6l4AWEZwTWOIkf1kGLMif1YwHYLHbktp/o+3TaEhI=";
   };
 
   build-system = [ setuptools ];
