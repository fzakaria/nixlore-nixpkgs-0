From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.alibabacloud-gateway-spi: 0.0.3 -> 0.0.4
Date: Thu, 25 Jun 2026 10:33:28 +0000
Message-ID: <535229.patch.1fbaeba51764@nixpkgs.nixlore.dev>
In-Reply-To: <535229@nixpkgs.nixlore.dev>
References: <535229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535229/commits/1fbaeba517640b4fb83cad9248fce5b7e0e8aa10
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-gateway-spi/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-spi/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-spi/default.nix
index c10f0691555b..eaeca6fb43a8 100644
--- a/pkgs/development/python-modules/alibabacloud-gateway-spi/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-gateway-spi/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-gateway-spi";
-  version = "0.0.3";
+  version = "0.0.4";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_gateway_spi";
     inherit (finalAttrs) version;
-    hash = "sha256-ENHFOj/F+HkV+9a0mFuYM4p3bptEoCY/VmQ8UEgiO4s=";
+    hash = "sha256-c9biDWW1Tu0m2JwZZA06dXLhjEXsraYn+Ab12+jtITA=";
   };
 
   build-system = [ setuptools ];
