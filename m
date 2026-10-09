From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-rds20140815: 15.9.1 -> 16.0.0
Date: Fri, 09 Oct 2026 07:49:58 +0000
Message-ID: <572039.patch.33d6f16e0242@nixpkgs.nixlore.dev>
In-Reply-To: <572039@nixpkgs.nixlore.dev>
References: <572039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572039/commits/33d6f16e024258c2f7a19bb2a07250b81789a282
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-rds20140815/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
index 268333b0347a..8d2091dcd6cc 100644
--- a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-rds20140815";
-  version = "15.9.1";
+  version = "16.0.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_rds20140815";
     inherit (finalAttrs) version;
-    hash = "sha256-nR1TzieZC84LqDnZWEVp5iTjCwwGU/MVbGSv2n0f4Eg=";
+    hash = "sha256-thTj0+SQmDmUBdIzJ8Ny0//HYsB0xJBtaCRjAzY254Q=";
   };
 
   build-system = [ setuptools ];
