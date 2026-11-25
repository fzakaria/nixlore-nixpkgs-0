From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.boto3-stubs: 1.44.10 -> 1.44.11
Date: Wed, 25 Nov 2026 10:50:57 +0000
Message-ID: <592982.patch.ca8eb43d5b2b@nixpkgs.nixlore.dev>
In-Reply-To: <592982@nixpkgs.nixlore.dev>
References: <592982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592982/commits/ca8eb43d5b2b94f6a79516a180ddb5a2b2eab3f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index 92f215122590..a46870edacbb 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.44.10";
+  version = "1.44.11";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-lJX9GL9vjPBbA5AqDl1KM3XAx/TbtrHRObiaoaIPGaY=";
+    hash = "sha256-juT9aLWtc5fp0RApD0/S6RhUnT09ZkqRTmWSZsBgTnU=";
   };
 
   build-system = [ setuptools ];
