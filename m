From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.broadbean: 0.14.0 -> 0.15.0
Date: Sat, 16 May 2026 14:04:18 +0000
Message-ID: <520931.patch.42375cf1a17f@nixpkgs.nixlore.dev>
In-Reply-To: <520931@nixpkgs.nixlore.dev>
References: <520931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520931/commits/42375cf1a17fa6021a01cc99394f2cacf67413d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/broadbean/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/broadbean/default.nix b/pkgs/development/python-modules/broadbean/default.nix
index ec06ff0530de..0e85040f5762 100644
--- a/pkgs/development/python-modules/broadbean/default.nix
+++ b/pkgs/development/python-modules/broadbean/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "broadbean";
-  version = "0.14.0";
+  version = "0.15.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-v+Ov6mlSnaJG98ooA9AhPGJflrFafKQoO5wi+PxcZVw=";
+    hash = "sha256-GTG7Vw0koeyDIkTlpRg8tRM0ESOJ9/3loLLRw3dCto0=";
   };
 
   nativeBuildInputs = [
