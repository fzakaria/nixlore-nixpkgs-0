From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.alibabacloud-vpc20160428: 7.3.1 -> 7.4.0
Date: Sat, 28 Nov 2026 08:54:30 +0000
Message-ID: <594506.patch.03c62a06cd9f@nixpkgs.nixlore.dev>
In-Reply-To: <594506@nixpkgs.nixlore.dev>
References: <594506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594506/commits/03c62a06cd9f556455607b96683eb03d29630841
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-vpc20160428/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
index 2679193c7750..f752f28401f4 100644
--- a/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-vpc20160428/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-vpc20160428";
-  version = "7.3.1";
+  version = "7.4.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_vpc20160428";
     inherit (finalAttrs) version;
-    hash = "sha256-niY8VknzkUc70Z3PDHwgeSpg/LrxXdiKz4srbQNAx6s=";
+    hash = "sha256-kJNGrBeK4IshqocBxL3upoyLpJzNW2uORgnd9WoBse0=";
   };
 
   build-system = [ setuptools ];
