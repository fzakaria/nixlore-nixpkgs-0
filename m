From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.codecarbon: 3.2.7 -> 3.2.8
Date: Mon, 15 Jun 2026 04:48:19 +0000
Message-ID: <531873.patch.71859186f2d5@nixpkgs.nixlore.dev>
In-Reply-To: <531873@nixpkgs.nixlore.dev>
References: <531873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531873/commits/71859186f2d55f21bcef4eb9b147480180a90515
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/codecarbon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/codecarbon/default.nix b/pkgs/development/python-modules/codecarbon/default.nix
index 18357da80608..c43e4d85f452 100644
--- a/pkgs/development/python-modules/codecarbon/default.nix
+++ b/pkgs/development/python-modules/codecarbon/default.nix
@@ -48,7 +48,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "codecarbon";
-  version = "3.2.7";
+  version = "3.2.8";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -56,7 +56,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mlco2";
     repo = "codecarbon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9eec43jszRCiA6oD3T8YTXXRkrq0ESLhSwmxL4Pg9fc=";
+    hash = "sha256-3EowSWIWMEBF8lEDtT/cof+qvu9uPbpFT6yZbb9nvXQ=";
   };
 
   build-system = [
