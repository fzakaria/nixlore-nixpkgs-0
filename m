From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.scim2-tester: 0.2.6 -> 0.2.8
Date: Mon, 13 Apr 2026 12:02:37 +0000
Message-ID: <509541.patch.dd2b5675ac29@nixpkgs.nixlore.dev>
In-Reply-To: <509541@nixpkgs.nixlore.dev>
References: <509541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509541/commits/dd2b5675ac29422590a3cf4fc4049f71da63af7f
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-scim/scim2-tester/compare/0.2.6...0.2.8

Changelog: https://github.com/python-scim/scim2-tester/releases/tag/0.2.8
---
 pkgs/development/python-modules/scim2-tester/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-tester/default.nix b/pkgs/development/python-modules/scim2-tester/default.nix
index 2d744bc95727..bedbcec478bf 100644
--- a/pkgs/development/python-modules/scim2-tester/default.nix
+++ b/pkgs/development/python-modules/scim2-tester/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "scim2-tester";
-  version = "0.2.6";
+  version = "0.2.8";
 
   pyproject = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "python-scim";
     repo = "scim2-tester";
     tag = version;
-    hash = "sha256-PoaY3gPSm+J/C1ad81Dmn7zrbf00pies8CLmLdV+gus=";
+    hash = "sha256-mWlIZC7080YABBWT2oNDVyrV5YrRzkzCUSZZBK7NNVM=";
   };
 
   postPatch = ''
