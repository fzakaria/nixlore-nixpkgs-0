From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.alibabacloud-rds20140815: 16.2.0 -> 16.2.1
Date: Fri, 04 Dec 2026 11:10:21 +0000
Message-ID: <597463.patch.6918d6cf7f84@nixpkgs.nixlore.dev>
In-Reply-To: <597463@nixpkgs.nixlore.dev>
References: <597463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597463/commits/6918d6cf7f849574ee39f1b1bc2d92bb723da7d0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-rds20140815/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
index 9745189c3d50..4df9904e90d6 100644
--- a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-rds20140815";
-  version = "16.2.0";
+  version = "16.2.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_rds20140815";
     inherit (finalAttrs) version;
-    hash = "sha256-h/G0RzPM5cOubAvXFJFjPh6Ca6xyNhPiM3tpTYBmZjI=";
+    hash = "sha256-J0Wht5BSiwLiX5VgMXSD/rfI1UsulOn0w88xqdAV2DA=";
   };
 
   build-system = [ setuptools ];
