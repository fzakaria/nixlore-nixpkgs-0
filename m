From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.pycync: 0.5.0 -> 0.6.1
Date: Fri, 06 Nov 2026 01:24:44 +0000
Message-ID: <583840.patch.a1b1bed52424@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/a1b1bed52424f85d720ddeebe15bf51042c7ff65
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycync/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycync/default.nix b/pkgs/development/python-modules/pycync/default.nix
index 5c8b0216bd5f..dc810a91ba07 100644
--- a/pkgs/development/python-modules/pycync/default.nix
+++ b/pkgs/development/python-modules/pycync/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pycync";
-  version = "0.5.0";
+  version = "0.6.1";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "Kinachi249";
     repo = "pycync";
     tag = "v${version}";
-    hash = "sha256-mYHUkenP0FMnwKOdZe4XjC/VnP3JJGPtuVdYR9UcouM=";
+    hash = "sha256-DB2nYO6uygCyZJKWnxL1SE5LczGi7y54dH9K/1l8PnY=";
   };
 
   build-system = [ hatchling ];
