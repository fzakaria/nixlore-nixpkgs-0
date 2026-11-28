From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.alibabacloud-sas20181203: 11.0.0 -> 12.0.0
Date: Sat, 28 Nov 2026 08:54:31 +0000
Message-ID: <594506.patch.6642848b9c6d@nixpkgs.nixlore.dev>
In-Reply-To: <594506@nixpkgs.nixlore.dev>
References: <594506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594506/commits/6642848b9c6d0d4e8f44eb112ef97f7db4dbe543
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-sas20181203/default.nix     | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
index 91c37af7f7d9..26dd830ff0fd 100644
--- a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  alibabacloud-gateway-pop,
   alibabacloud-tea-openapi,
   buildPythonPackage,
   darabonba-core,
@@ -9,18 +10,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-sas20181203";
-  version = "11.0.0";
+  version = "12.0.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_sas20181203";
     inherit (finalAttrs) version;
-    hash = "sha256-k22OaDWn2Q1/0+2PNXk58FpfIc0zYW6v2Ok10IUIUyY=";
+    hash = "sha256-GW5LShTD45ilF+08bVpLo+DvMLAlLUzNaKTzWYk2Y2U=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
+    alibabacloud-gateway-pop
     alibabacloud-tea-openapi
     darabonba-core
   ];
