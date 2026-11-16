From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.alibabacloud-rds20140815: 16.1.1 -> 16.2.0
Date: Mon, 16 Nov 2026 23:52:08 +0000
Message-ID: <589240.patch.41e54517ac43@nixpkgs.nixlore.dev>
In-Reply-To: <589240@nixpkgs.nixlore.dev>
References: <589240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589240/commits/41e54517ac438e692b4f536dfcee6a4a1389e982
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-rds20140815/default.nix     | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
index 897677e5b470..215e380857a3 100644
--- a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  alibabacloud-gateway-pop,
   alibabacloud-endpoint-util,
   alibabacloud-openapi-util,
   alibabacloud-tea-openapi,
@@ -11,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-rds20140815";
-  version = "16.1.1";
+  version = "16.2.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,12 +20,13 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_rds20140815";
     inherit (finalAttrs) version;
-    hash = "sha256-3kFfMLz6XyiQQdJQxPMktIHiRLeeoJykFzInRWmgRUI=";
+    hash = "sha256-h/G0RzPM5cOubAvXFJFjPh6Ca6xyNhPiM3tpTYBmZjI=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
+    alibabacloud-gateway-pop
     alibabacloud-endpoint-util
     alibabacloud-openapi-util
     alibabacloud-tea-openapi
