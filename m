From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-gateway-oss: 0.0.28 -> 0.0.29
Date: Sat, 15 Aug 2026 19:40:07 +0000
Message-ID: <553080.patch.8f3ebf4b53b1@nixpkgs.nixlore.dev>
In-Reply-To: <553080@nixpkgs.nixlore.dev>
References: <553080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553080/commits/8f3ebf4b53b1d15f4fee56569abc8bfd65bbb4b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-gateway-oss/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix
index 6455ca6d1f5d..4e3df395d334 100644
--- a/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-gateway-oss";
-  version = "0.0.28";
+  version = "0.0.29";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_gateway_oss";
     inherit (finalAttrs) version;
-    hash = "sha256-h2jZhW+NxwLGHk/VAJexPf1DhsiYT+qMe0iPmEgakR0=";
+    hash = "sha256-fsjqL3+DvHIBMm1sI2DHj9CSvBkxxYJNNotG1Nh3m+4=";
   };
 
   build-system = [ setuptools ];
