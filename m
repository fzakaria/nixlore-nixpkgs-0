From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coloraide: 4.7.2 -> 5.1
Date: Tue, 02 Sep 2025 12:22:15 +0000
Message-ID: <439526.patch.53ae17a6880b@nixpkgs.nixlore.dev>
In-Reply-To: <439526@nixpkgs.nixlore.dev>
References: <439526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439526/commits/53ae17a6880b75ea73b1312a75d0f8ec06ccbfd6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coloraide/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coloraide/default.nix b/pkgs/development/python-modules/coloraide/default.nix
index 03c702dde374..bba8d188d903 100644
--- a/pkgs/development/python-modules/coloraide/default.nix
+++ b/pkgs/development/python-modules/coloraide/default.nix
@@ -7,7 +7,7 @@
 }:
 let
   pname = "coloraide";
-  version = "4.7.2";
+  version = "5.1";
 in
 buildPythonPackage {
   inherit pname version;
@@ -15,7 +15,7 @@ buildPythonPackage {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-fomOKtF3hzgJvR9f2x2QYYrYdASf6tlS/0Rw0VdmbUs=";
+    hash = "sha256-DfBmpjbb2EgZgfrEkCQNPtkGtANDx8AXErPfVC8rJ1A=";
   };
 
   build-system = [
