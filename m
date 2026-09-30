From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.llvmlite: 0.49.0 -> 0.50.0
Date: Wed, 30 Sep 2026 16:47:23 +0000
Message-ID: <568729.patch.d6d547f77d62@nixpkgs.nixlore.dev>
In-Reply-To: <568729@nixpkgs.nixlore.dev>
References: <568729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568729/commits/d6d547f77d62a73a28d9332bd80c1380b143d7a2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/numba/llvmlite/compare/v0.49.0...v0.50.0

Changelog: https://github.com/numba/llvmlite/blob/v0.50.0/CHANGE_LOG
---
 pkgs/development/python-modules/llvmlite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llvmlite/default.nix b/pkgs/development/python-modules/llvmlite/default.nix
index e7c1181839d7..4487d1eb5c70 100644
--- a/pkgs/development/python-modules/llvmlite/default.nix
+++ b/pkgs/development/python-modules/llvmlite/default.nix
@@ -25,7 +25,7 @@ in
 
 buildPythonPackage (finalAttrs: {
   pname = "llvmlite";
-  version = "0.49.0";
+  version = "0.50.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     owner = "numba";
     repo = "llvmlite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AUte9llrcPl2z4ipkZ3PGeryDveZ9vj5oaBQtzGaT+w=";
+    hash = "sha256-JNnzfwMtQ2Hqdjs8QOr3KHFVulKCgkg0KHS9kDOvxSs=";
   };
 
   build-system = [
