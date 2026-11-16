From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.alibabacloud-cs20151215: 7.2.5 -> 7.4.0
Date: Mon, 16 Nov 2026 23:52:06 +0000
Message-ID: <589240.patch.88b5aeb2c8d2@nixpkgs.nixlore.dev>
In-Reply-To: <589240@nixpkgs.nixlore.dev>
References: <589240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589240/commits/88b5aeb2c8d2e802e4bcedb7141d7bdd9ef920f0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-cs20151215/default.nix      | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
index d12fd3e86560..8df408691d40 100644
--- a/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-cs20151215/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  alibabacloud-gateway-pop,
   alibabacloud-tea-openapi,
   buildPythonPackage,
   darabonba-core,
@@ -9,7 +10,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-cs20151215";
-  version = "7.2.5";
+  version = "7.4.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,12 +18,13 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_cs20151215";
     inherit (finalAttrs) version;
-    hash = "sha256-a57GD8/CE0EtF3tvNRByI+5S7tk0kfbkyfNFJhIBhxU=";
+    hash = "sha256-38lVsIEXiZs69J9v64vxNfmPAEPXPs90unRec0y6M8A=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
+    alibabacloud-gateway-pop
     alibabacloud-tea-openapi
     darabonba-core
   ];
