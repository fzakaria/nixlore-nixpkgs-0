From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alibabacloud-vpc20160428: 7.4.0 -> 7.4.2
Date: Thu, 03 Dec 2026 08:54:28 +0000
Message-ID: <596996.patch.9b17f1856c0b@nixpkgs.nixlore.dev>
In-Reply-To: <596996@nixpkgs.nixlore.dev>
References: <596996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596996/commits/9b17f1856c0b094d3324e73601445775a3bda1e7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-vpc20160428/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
index f752f28401f4..8e2213730ea2 100644
--- a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-vpc20160428";
-  version = "7.4.0";
+  version = "7.4.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_vpc20160428";
     inherit (finalAttrs) version;
-    hash = "sha256-kJNGrBeK4IshqocBxL3upoyLpJzNW2uORgnd9WoBse0=";
+    hash = "sha256-Iq+WSNQS2XgOEZ+a8ReZGq7Hlx+QXt3JB4UabKXuiBA=";
   };
 
   build-system = [ setuptools ];
