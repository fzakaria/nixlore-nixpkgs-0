From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.alibabacloud-gateway-oss-util: 0.0.13 -> 0.0.14
Date: Fri, 16 Oct 2026 19:44:51 +0000
Message-ID: <574956.patch.3f7fe35d9a68@nixpkgs.nixlore.dev>
In-Reply-To: <574956@nixpkgs.nixlore.dev>
References: <574956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574956/commits/3f7fe35d9a680df2eee1450f39de972e025f4b2f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-gateway-oss-util/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-oss-util/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-oss-util/default.nix
index 508fa9515da4..37ea0b2ffc89 100644
--- a/pkgs/development/python-modules/alibabacloud-gateway-oss-util/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-gateway-oss-util/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-gateway-oss-util";
-  version = "0.0.13";
+  version = "0.0.14";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -15,7 +15,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_gateway_oss_util";
     inherit (finalAttrs) version;
-    hash = "sha256-RlWx2oGOieifxcs0UHhapFVZT5XYJAR3EXPJuJXtMDc=";
+    hash = "sha256-OHOjPeo3RKaFvnctxK00XmlGZSMVU5kozIY3S3vfy50=";
   };
 
   build-system = [ setuptools ];
