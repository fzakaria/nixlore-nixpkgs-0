From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ldappool: 3.0.0 -> 3.1.0
Date: Tue, 17 Nov 2026 05:44:35 +0000
Message-ID: <589338.patch.1263ea20f779@nixpkgs.nixlore.dev>
In-Reply-To: <589338@nixpkgs.nixlore.dev>
References: <589338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589338/commits/1263ea20f7792bc6c0200cc683d8cc693dd7f680
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ldappool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ldappool/default.nix b/pkgs/development/python-modules/ldappool/default.nix
index e7d0ae891d09..b4bd93529841 100644
--- a/pkgs/development/python-modules/ldappool/default.nix
+++ b/pkgs/development/python-modules/ldappool/default.nix
@@ -16,13 +16,13 @@
 
 buildPythonPackage rec {
   pname = "ldappool";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "ldappool";
     inherit version;
-    hash = "sha256-S7WbfWsRQH9I7gGngSZ+PIupjZH0JoBqxyCGEq4Ie4Y=";
+    hash = "sha256-cBjTwihGEZPnbEbffLkLFAmZ23YK6nwrczCIqa3dX/c=";
   };
 
   build-system = [
