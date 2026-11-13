From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.citeproc-py: 0.12.1 -> 0.12.3
Date: Fri, 13 Nov 2026 16:40:18 +0000
Message-ID: <587759.patch.6b7381503ae8@nixpkgs.nixlore.dev>
In-Reply-To: <587759@nixpkgs.nixlore.dev>
References: <587759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587759/commits/6b7381503ae8f67f61e3291dab914110c4e4e263
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/citeproc-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/citeproc-py/default.nix b/pkgs/development/python-modules/citeproc-py/default.nix
index cc552e6b9f53..f43d07ff19cc 100644
--- a/pkgs/development/python-modules/citeproc-py/default.nix
+++ b/pkgs/development/python-modules/citeproc-py/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "citeproc-py";
-  version = "0.12.1";
+  version = "0.12.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "citeproc_py";
     inherit version;
-    hash = "sha256-SXxiannnOMzrBuYUTSFtEggUZJ19AcFX+9voNxSfRZk=";
+    hash = "sha256-MDak8/fRTO6DvysXq4TBy93Y+UWrXOEEvWJ7Ffe625Y=";
   };
 
   build-system = [
