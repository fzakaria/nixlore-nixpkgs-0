From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.model-checker: 1.2.12 -> 1.3.3
Date: Sat, 15 Aug 2026 10:09:38 +0000
Message-ID: <552936.patch.05f709987948@nixpkgs.nixlore.dev>
In-Reply-To: <552936@nixpkgs.nixlore.dev>
References: <552936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552936/commits/05f709987948de62b0b4a569ebfd3cd14faa2008
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/model-checker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/model-checker/default.nix b/pkgs/development/python-modules/model-checker/default.nix
index 052b0d2bed0b..f1ec4a283cb5 100644
--- a/pkgs/development/python-modules/model-checker/default.nix
+++ b/pkgs/development/python-modules/model-checker/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "model-checker";
-  version = "1.2.12";
+  version = "1.3.3";
   pyproject = true;
 
   src = fetchPypi {
     pname = "model_checker";
     inherit version;
-    hash = "sha256-vIH3CFgFEO+UlmpS7FhBsQtZv5Yep4OQ6koMGzyJGa4=";
+    hash = "sha256-Hg7i55s31qyauErTUIcZkkLs0KOI77DMhqRVI6Xkc5Y=";
   };
 
   # z3 does not provide a dist-info, so python-runtime-deps-check will fail
