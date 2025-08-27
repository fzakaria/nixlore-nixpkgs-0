From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiopg: 1.4.0 -> 1.5.0a1
Date: Wed, 27 Aug 2025 08:32:21 +0000
Message-ID: <437442.patch.414191f2623f@nixpkgs.nixlore.dev>
In-Reply-To: <437442@nixpkgs.nixlore.dev>
References: <437442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437442/commits/414191f2623fa2f1d493b2928f78ccb9ce29f3de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiopg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiopg/default.nix b/pkgs/development/python-modules/aiopg/default.nix
index 6225d1d9f0f6..0ded95afc7ce 100644
--- a/pkgs/development/python-modules/aiopg/default.nix
+++ b/pkgs/development/python-modules/aiopg/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "aiopg";
-  version = "1.4.0";
+  version = "1.5.0a1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "aio-libs";
     repo = "aiopg";
     rev = "v${version}";
-    hash = "sha256-GD5lRSUjASTwBk5vEK8v3xD8eNyxpwSrO3HHvtwubmk=";
+    hash = "sha256-9NS4oAaSODNGFcV4QHGD6PyS6wG9gsdqnSk3S24lrz0=";
   };
 
   propagatedBuildInputs = [
