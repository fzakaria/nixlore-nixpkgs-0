From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyathena: 3.36.0 -> 3.37.0
Date: Fri, 02 Oct 2026 18:22:49 +0000
Message-ID: <569537.patch.81317bcb5fa6@nixpkgs.nixlore.dev>
In-Reply-To: <569537@nixpkgs.nixlore.dev>
References: <569537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569537/commits/81317bcb5fa639d8002d5d97b9c47cf92949c697
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyathena/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyathena/default.nix b/pkgs/development/python-modules/pyathena/default.nix
index f384fcec1a12..da88affc56a7 100644
--- a/pkgs/development/python-modules/pyathena/default.nix
+++ b/pkgs/development/python-modules/pyathena/default.nix
@@ -17,12 +17,12 @@
 
 buildPythonPackage rec {
   pname = "pyathena";
-  version = "3.36.0";
+  version = "3.37.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-AN2Y/6d/HKMLMLNVXru04vccVdMt2LJKCDioE1k/J94=";
+    hash = "sha256-yjzj7xjt7c0sRc4uv6yp6ar5JJFhdJpy9HBi/rRAN+o=";
   };
 
   build-system = [
