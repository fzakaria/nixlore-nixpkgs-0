From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-vpc20160428: 7.1.3 -> 7.1.4
Date: Thu, 30 Jul 2026 17:23:17 +0000
Message-ID: <547461.patch.e2abd85f6990@nixpkgs.nixlore.dev>
In-Reply-To: <547461@nixpkgs.nixlore.dev>
References: <547461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547461/commits/e2abd85f69908d6c7f94afbbe6e2f1ab4a77a5af
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-vpc20160428/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
index 93767f4a0236..b1e09013baf8 100644
--- a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-vpc20160428";
-  version = "7.1.3";
+  version = "7.1.4";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_vpc20160428";
     inherit (finalAttrs) version;
-    hash = "sha256-Hmrk0SWSH/r6Oa3LdpFjqIPko9ZdKt7Tl3ACxWnH9qM=";
+    hash = "sha256-ykzW13P4/O5/oKeQIHFbz+f5pQ6ymwrVbQUcinSq/7I=";
   };
 
   build-system = [ setuptools ];
