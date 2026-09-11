From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.boto3-stubs: 1.43.91 -> 1.43.92
Date: Fri, 11 Sep 2026 08:30:06 +0000
Message-ID: <562211.patch.9760b91b7a74@nixpkgs.nixlore.dev>
In-Reply-To: <562211@nixpkgs.nixlore.dev>
References: <562211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562211/commits/9760b91b7a7423f0028f37fd3d495b5e30511b48
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index fbbce295b605..70f043d37a6a 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.91";
+  version = "1.43.92";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-fpsXQ9VYhVsanI9vz+0dxN+1mnhDq8bkwlUT6GofNEE=";
+    hash = "sha256-vhwoEiR2BkwFgQtg7d6B0bl8y9gLpPEricJt+ZlM08c=";
   };
 
   build-system = [ setuptools ];
