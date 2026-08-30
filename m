From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.boto3-stubs: 1.43.82 -> 1.43.83
Date: Sun, 30 Aug 2026 08:13:28 +0000
Message-ID: <557927.patch.aca76ce308ee@nixpkgs.nixlore.dev>
In-Reply-To: <557927@nixpkgs.nixlore.dev>
References: <557927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557927/commits/aca76ce308eef754f4f2db4e80f8cd1ddf264eaa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index a2d3cb907715..2dde048c2cd9 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.82";
+  version = "1.43.83";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-8k2JQABvX+FyqItH4TrffzLiqOVMn1TA0VRiN+8Zb48=";
+    hash = "sha256-rI81zqbBJSmOMFFiVc9ha6YShd9RiKxOz9ONlQY0bJk=";
   };
 
   build-system = [ setuptools ];
