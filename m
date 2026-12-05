From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.citeproc-py: 0.12.3 -> 0.13.0
Date: Sat, 05 Dec 2026 19:34:21 +0000
Message-ID: <598071.patch.7a01e2b19083@nixpkgs.nixlore.dev>
In-Reply-To: <598071@nixpkgs.nixlore.dev>
References: <598071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598071/commits/7a01e2b19083ff2dfc51f5acfffdd24285e17182
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/citeproc-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/citeproc-py/default.nix b/pkgs/development/python-modules/citeproc-py/default.nix
index f43d07ff19cc..21d390c9063f 100644
--- a/pkgs/development/python-modules/citeproc-py/default.nix
+++ b/pkgs/development/python-modules/citeproc-py/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "citeproc-py";
-  version = "0.12.3";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "citeproc_py";
     inherit version;
-    hash = "sha256-MDak8/fRTO6DvysXq4TBy93Y+UWrXOEEvWJ7Ffe625Y=";
+    hash = "sha256-+JvLc2b2PT7ryrZmZ76BvnXWK25uBQ5YUED+Odp+Kpc=";
   };
 
   build-system = [
