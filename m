From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] python3Packages.boto3-stubs: 1.43.118 -> 1.43.119
Date: Tue, 27 Oct 2026 19:43:15 +0000
Message-ID: <579771.patch.66c7c3078096@nixpkgs.nixlore.dev>
In-Reply-To: <579771@nixpkgs.nixlore.dev>
References: <579771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579771/commits/66c7c3078096296a45470a6f943c048c5d9656dd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index a63f22359990..57dbcd8cb93a 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.118";
+  version = "1.43.119";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-EaObIvq9SsBTKQSwUi50kcxUsacQ4E6tMHEc6v2muk8=";
+    hash = "sha256-VzTlw2SW1qQcn/okf66D7OXhSx2jMiKGFIKXT19n5I8=";
   };
 
   build-system = [ setuptools ];
