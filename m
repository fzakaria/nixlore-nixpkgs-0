From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] python3Packages.boto3-stubs: 1.43.108 -> 1.43.109
Date: Thu, 08 Oct 2026 05:40:42 +0000
Message-ID: <571617.patch.8c5919509818@nixpkgs.nixlore.dev>
In-Reply-To: <571617@nixpkgs.nixlore.dev>
References: <571617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571617/commits/8c59195098184fb2fc573641cec4aae0ae8610b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index f4d1c1b98b87..8f427177d971 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.108";
+  version = "1.43.109";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-oe0ptMeVdWjmJh/DbUxZAlwASZeiKejwGUDCBfISjko=";
+    hash = "sha256-7hkBvSmMWYAMgW9nQRCB37Dl2KVRDYXSK9FIEYD0m6I=";
   };
 
   build-system = [ setuptools ];
