From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] python3Packages.boto3-stubs: 1.43.11 -> 1.43.12
Date: Thu, 21 May 2026 07:36:04 +0000
Message-ID: <522514.patch.1cf5bc6ec8a0@nixpkgs.nixlore.dev>
In-Reply-To: <522514@nixpkgs.nixlore.dev>
References: <522514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522514/commits/1cf5bc6ec8a0b69cab870c59d5f920c45645f482
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index e041fabc9cd9..d2f1d3e16e6f 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.11";
+  version = "1.43.12";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-PZ9xPo1eVRFtQCSYCHvRubj8m11abbrcp7uJus0ki0E=";
+    hash = "sha256-ht+brXEB5VIyxcQ2tykQMCpZIm8vxtzrsfDpxo5t924=";
   };
 
   build-system = [ setuptools ];
