From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] python3Packages.boto3-stubs: 1.43.123 -> 1.43.124
Date: Thu, 05 Nov 2026 00:42:24 +0000
Message-ID: <583400.patch.71c93089c775@nixpkgs.nixlore.dev>
In-Reply-To: <583400@nixpkgs.nixlore.dev>
References: <583400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583400/commits/71c93089c775dcc44e5f8b68e0c03261983faeaf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 4f3a5a5773c8..1745b3100e31 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.123";
+  version = "1.43.124";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-fgVl7yxSnEylafUbqtKvMGyOuj3bWBSo/8qMn7B8djo=";
+    hash = "sha256-fECq+/OUWkwVTF7ZsaL1zGVM/byX9bYUI4jsMpOQycM=";
   };
 
   build-system = [ setuptools ];
