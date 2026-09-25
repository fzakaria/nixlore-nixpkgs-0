From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] python3Packages.boto3-stubs: 1.43.100 -> 1.43.101
Date: Fri, 25 Sep 2026 06:55:31 +0000
Message-ID: <566734.patch.3084d17bb41b@nixpkgs.nixlore.dev>
In-Reply-To: <566734@nixpkgs.nixlore.dev>
References: <566734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566734/commits/3084d17bb41b58b81eefaa0670496dd0614b59d6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 994c98b38c85..f3b230c64c3b 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.100";
+  version = "1.43.101";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-gOCV1ilpCWpVyfHhgS7cN3FAdOZxfnCp2mk3f1QmP0A=";
+    hash = "sha256-wf0IExjJvqqYCyr3J+l3S1Cc/iBKnFxBMh2OsBj3QkA=";
   };
 
   build-system = [ setuptools ];
