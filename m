From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.boto3-stubs: 1.43.64 -> 1.43.65
Date: Fri, 10 Jul 2026 15:23:59 +0000
Message-ID: <540401.patch.75fd06f00c35@nixpkgs.nixlore.dev>
In-Reply-To: <540401@nixpkgs.nixlore.dev>
References: <540401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540401/commits/75fd06f00c352c9f1c38d5f7b854c2a5cf966b35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 8df9e0f9eb37..7b907cb405c1 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.64";
+  version = "1.43.65";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-coJym7MD6kvZ5WhSBJ8Sr1Y768p3wD/A6geIZCfMUDU=";
+    hash = "sha256-fmtQ/Tq6/xcF+WqMwUWC7L3LUsHDVLY7Ic7knrxObQA=";
   };
 
   build-system = [ setuptools ];
