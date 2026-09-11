From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bce-python-sdk: 0.9.76 -> 0.9.84
Date: Fri, 11 Sep 2026 03:19:31 +0000
Message-ID: <562107.patch.cde1b69bc2a4@nixpkgs.nixlore.dev>
In-Reply-To: <562107@nixpkgs.nixlore.dev>
References: <562107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562107/commits/cde1b69bc2a4bcb97b28c6700e5154212fee50c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bce-python-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bce-python-sdk/default.nix b/pkgs/development/python-modules/bce-python-sdk/default.nix
index 3597bc93eb16..dc8776005867 100644
--- a/pkgs/development/python-modules/bce-python-sdk/default.nix
+++ b/pkgs/development/python-modules/bce-python-sdk/default.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "0.9.76";
+  version = "0.9.84";
 in
 buildPythonPackage {
   pname = "bce-python-sdk";
@@ -19,7 +19,7 @@ buildPythonPackage {
   src = fetchPypi {
     pname = "bce_python_sdk";
     inherit version;
-    hash = "sha256-AcYwzo3L+L4FY9ZfGLUgHqrGvZVLPcd2BArsJo+Btv8=";
+    hash = "sha256-iR2LqTBq62vphLyo6BpZ38eU2FhKC5VPa68GfJxw4iY=";
   };
 
   patches = [
