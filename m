From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.alibabacloud-gateway-oss: 0.0.27 -> 0.0.28
Date: Fri, 14 Aug 2026 06:59:36 +0000
Message-ID: <552559.patch.bf02b17561af@nixpkgs.nixlore.dev>
In-Reply-To: <552559@nixpkgs.nixlore.dev>
References: <552559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552559/commits/bf02b17561af69e38839a293611129fb4da30db7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-gateway-oss/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix
index fe70db7d78ff..6455ca6d1f5d 100644
--- a/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-gateway-oss/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-gateway-oss";
-  version = "0.0.27";
+  version = "0.0.28";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_gateway_oss";
     inherit (finalAttrs) version;
-    hash = "sha256-sUBDgkDLzieRDe08J2iVdcAwHwrhGghKqii3ST3rYFI=";
+    hash = "sha256-h2jZhW+NxwLGHk/VAJexPf1DhsiYT+qMe0iPmEgakR0=";
   };
 
   build-system = [ setuptools ];
