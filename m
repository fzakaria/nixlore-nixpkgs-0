From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-vpc20160428: 7.4.2 -> 7.5.0
Date: Sat, 05 Dec 2026 11:52:02 +0000
Message-ID: <597902.patch.193f17430eeb@nixpkgs.nixlore.dev>
In-Reply-To: <597902@nixpkgs.nixlore.dev>
References: <597902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597902/commits/193f17430eebc0ae73df2f216ff9a8702f0eb985
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-vpc20160428/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
index 8e2213730ea2..ac81672013a7 100644
--- a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-vpc20160428";
-  version = "7.4.2";
+  version = "7.5.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_vpc20160428";
     inherit (finalAttrs) version;
-    hash = "sha256-Iq+WSNQS2XgOEZ+a8ReZGq7Hlx+QXt3JB4UabKXuiBA=";
+    hash = "sha256-ELs13PoWEXvGUQ1d05LgjKEKFaTj/+pBNNmVuyW4ESw=";
   };
 
   build-system = [ setuptools ];
