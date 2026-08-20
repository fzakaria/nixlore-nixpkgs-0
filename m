From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] python3Packages.boto3-stubs: 1.43.74 -> 1.43.76
Date: Thu, 20 Aug 2026 20:15:15 +0000
Message-ID: <554807.patch.38866d5238b0@nixpkgs.nixlore.dev>
In-Reply-To: <554807@nixpkgs.nixlore.dev>
References: <554807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554807/commits/38866d5238b0a8519f56fdb5f9fb3f8cac46a524
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 79d9662d7099..cc398528fff9 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.74";
+  version = "1.43.76";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-KEZ8z8i2aw00Fam4BEjVFMOUom40XWjilbdJpQuevLo=";
+    hash = "sha256-owrhzX/uEE+cDB2tGQE3/YTjb7D5oFCDvsquz6yZ6wE=";
   };
 
   build-system = [ setuptools ];
