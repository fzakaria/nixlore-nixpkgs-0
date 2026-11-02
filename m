From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.citeproc-py: 0.11.1 -> 0.12.1
Date: Mon, 02 Nov 2026 08:25:07 +0000
Message-ID: <582135.patch.fde5ca69d34a@nixpkgs.nixlore.dev>
In-Reply-To: <582135@nixpkgs.nixlore.dev>
References: <582135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582135/commits/fde5ca69d34a7f95ca746ea72136c385a010edb2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/citeproc-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/citeproc-py/default.nix b/pkgs/development/python-modules/citeproc-py/default.nix
index e9c7f45cdae6..cc552e6b9f53 100644
--- a/pkgs/development/python-modules/citeproc-py/default.nix
+++ b/pkgs/development/python-modules/citeproc-py/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "citeproc-py";
-  version = "0.11.1";
+  version = "0.12.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "citeproc_py";
     inherit version;
-    hash = "sha256-8vmmTNmAcGoMrF3rdXnm+KzIfOAUBSDMnzAmLSDDUwc=";
+    hash = "sha256-SXxiannnOMzrBuYUTSFtEggUZJ19AcFX+9voNxSfRZk=";
   };
 
   build-system = [
