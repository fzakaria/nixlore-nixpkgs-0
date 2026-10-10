From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-sas20181203: 10.2.0 -> 10.2.1
Date: Sat, 10 Oct 2026 08:12:15 +0000
Message-ID: <572389.patch.7149d8d7085e@nixpkgs.nixlore.dev>
In-Reply-To: <572389@nixpkgs.nixlore.dev>
References: <572389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572389/commits/7149d8d7085e1f76782730726590780ef9c2aee5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-sas20181203/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
index 7aedea9842f3..c564cbaad9b3 100644
--- a/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-sas20181203/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-sas20181203";
-  version = "10.2.0";
+  version = "10.2.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_sas20181203";
     inherit (finalAttrs) version;
-    hash = "sha256-zPn1w2gzabeCZbeSv3SD8MswaJhJRcMmUjhasHZ6VoU=";
+    hash = "sha256-0zHDaDxNsOv6zui31e1dcRd3XQ0cAyh0KKnRYJD1KBM=";
   };
 
   build-system = [ setuptools ];
