From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.boto3-stubs: 1.43.99 -> 1.43.100
Date: Wed, 23 Sep 2026 11:25:22 +0000
Message-ID: <566154.patch.730b4026cc0c@nixpkgs.nixlore.dev>
In-Reply-To: <566154@nixpkgs.nixlore.dev>
References: <566154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566154/commits/730b4026cc0cf90d1fad7e79854fca91bae8979b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 27b80f5607e7..994c98b38c85 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.99";
+  version = "1.43.100";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-0Q3uVz681PmzFpMRchdn+Cn5zLnEJpBzHiqX8Tpt6vE=";
+    hash = "sha256-gOCV1ilpCWpVyfHhgS7cN3FAdOZxfnCp2mk3f1QmP0A=";
   };
 
   build-system = [ setuptools ];
