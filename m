From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.model-checker: 1.3.3 -> 1.3.9
Date: Thu, 03 Sep 2026 10:47:40 +0000
Message-ID: <559487.patch.79b83d1caad6@nixpkgs.nixlore.dev>
In-Reply-To: <559487@nixpkgs.nixlore.dev>
References: <559487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559487/commits/79b83d1caad688adf0f89ae289c20e49dca67045
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/model-checker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/model-checker/default.nix b/pkgs/development/python-modules/model-checker/default.nix
index 2cabf37d6e66..ed474b3a6107 100644
--- a/pkgs/development/python-modules/model-checker/default.nix
+++ b/pkgs/development/python-modules/model-checker/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "model-checker";
-  version = "1.3.3";
+  version = "1.3.9";
   pyproject = true;
 
   src = fetchPypi {
     pname = "model_checker";
     inherit (finalAttrs) version;
-    hash = "sha256-Hg7i55s31qyauErTUIcZkkLs0KOI77DMhqRVI6Xkc5Y=";
+    hash = "sha256-DBpp+CmSgQckAC0xVLxHzqvz1uKa5USG1vdMzj4HNr0=";
   };
 
   # z3 does not provide a dist-info, so python-runtime-deps-check will fail
