From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sparsediffpy: 0.5.1 -> 0.6.0
Date: Sun, 12 Jul 2026 04:17:27 +0000
Message-ID: <540945.patch.e87e716dbbe4@nixpkgs.nixlore.dev>
In-Reply-To: <540945@nixpkgs.nixlore.dev>
References: <540945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540945/commits/e87e716dbbe456d7fa1092d69a82a2064cbe86da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sparsediffpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sparsediffpy/default.nix b/pkgs/development/python-modules/sparsediffpy/default.nix
index 2a82b7b7d507..5332f80bf20d 100644
--- a/pkgs/development/python-modules/sparsediffpy/default.nix
+++ b/pkgs/development/python-modules/sparsediffpy/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sparsediffpy";
-  version = "0.5.1";
+  version = "0.6.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     # SparseDiffEngine is built from source and their cmake does not support finding it on the
     # system. We fallback to using the git submodule approach for now.
     fetchSubmodules = true;
-    hash = "sha256-PqtD3FjOpYLuu5ddeTdJ1UcL4Wvcv6RoZFGchpVdBAI=";
+    hash = "sha256-FpHzbj7uEa3BTEzdqMu2QxDRXOnQd9Gu9H6hoMAT41E=";
   };
 
   build-system = [
