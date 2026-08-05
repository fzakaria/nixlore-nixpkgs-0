From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-vpc20160428: 7.1.4 -> 7.1.5
Date: Wed, 05 Aug 2026 07:38:40 +0000
Message-ID: <549425.patch.564c339d4c27@nixpkgs.nixlore.dev>
In-Reply-To: <549425@nixpkgs.nixlore.dev>
References: <549425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549425/commits/564c339d4c275d8c394bf7dbf019eb2ea8c40e57
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-vpc20160428/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
index b1e09013baf8..1d862fe967d4 100644
--- a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-vpc20160428";
-  version = "7.1.4";
+  version = "7.1.5";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_vpc20160428";
     inherit (finalAttrs) version;
-    hash = "sha256-ykzW13P4/O5/oKeQIHFbz+f5pQ6ymwrVbQUcinSq/7I=";
+    hash = "sha256-SRij97G48L4BbFfOw6ZQtJ+x/bocK9vJOU4CBXfse5Q=";
   };
 
   build-system = [ setuptools ];
