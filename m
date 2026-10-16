From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.alibabacloud-rds20140815: 16.0.0 -> 16.0.1
Date: Fri, 16 Oct 2026 19:44:50 +0000
Message-ID: <574956.patch.2d7d2d99706c@nixpkgs.nixlore.dev>
In-Reply-To: <574956@nixpkgs.nixlore.dev>
References: <574956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574956/commits/2d7d2d99706c5580be7ec08bb15e6ccd51c02ee0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-rds20140815/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
index 8d2091dcd6cc..054bf7a13f65 100644
--- a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-rds20140815";
-  version = "16.0.0";
+  version = "16.0.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_rds20140815";
     inherit (finalAttrs) version;
-    hash = "sha256-thTj0+SQmDmUBdIzJ8Ny0//HYsB0xJBtaCRjAzY254Q=";
+    hash = "sha256-0r5389UCmIaRueYGBMM6a23wAVgRd5R6Wk77rvvv8H8=";
   };
 
   build-system = [ setuptools ];
