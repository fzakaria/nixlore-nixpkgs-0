From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.alibabacloud-rds20140815: 16.2.1 -> 16.3.0
Date: Thu, 10 Dec 2026 08:01:37 +0000
Message-ID: <600221.patch.46c57479cd8a@nixpkgs.nixlore.dev>
In-Reply-To: <600221@nixpkgs.nixlore.dev>
References: <600221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600221/commits/46c57479cd8aa556eb0d149f94e2f58a3de4e6d7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-rds20140815/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
index 4df9904e90d6..0bd2b0ffc5a1 100644
--- a/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-rds20140815/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-rds20140815";
-  version = "16.2.1";
+  version = "16.3.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_rds20140815";
     inherit (finalAttrs) version;
-    hash = "sha256-J0Wht5BSiwLiX5VgMXSD/rfI1UsulOn0w88xqdAV2DA=";
+    hash = "sha256-wa3qRa1/sBUJwMgBmUWB/xK+x5OCxbuDyVnv9NPJ/H8=";
   };
 
   build-system = [ setuptools ];
