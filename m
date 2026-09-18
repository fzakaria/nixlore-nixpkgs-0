From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-vpc20160428: 7.2.1 -> 7.2.2
Date: Fri, 18 Sep 2026 08:48:37 +0000
Message-ID: <564488.patch.a3cb156544b5@nixpkgs.nixlore.dev>
In-Reply-To: <564488@nixpkgs.nixlore.dev>
References: <564488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564488/commits/a3cb156544b526c40da553a46b3d9494f979c70f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-vpc20160428/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
index 00df91098d84..7360695e2175 100644
--- a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-vpc20160428";
-  version = "7.2.1";
+  version = "7.2.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "alibabacloud_vpc20160428";
     inherit (finalAttrs) version;
-    hash = "sha256-AqxJfee3Eq3w8CueS2WjAEgrw7mH6nWeqqc6gdIXONA=";
+    hash = "sha256-KMjDLf4nj5lVH4tQqbPqI+7BsRVCj0L1vs3MIwTjs0E=";
   };
 
   build-system = [ setuptools ];
