From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.primp: 2.0.0 -> 2.0.1
Date: Thu, 17 Sep 2026 23:07:13 +0000
Message-ID: <564371.patch.94e0adf3791f@nixpkgs.nixlore.dev>
In-Reply-To: <564371@nixpkgs.nixlore.dev>
References: <564371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564371/commits/94e0adf3791fc1ae33a08735f5d26f3e2f501f05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/primp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
index 176b6f35d903..546b499d8989 100644
--- a/pkgs/development/python-modules/primp/default.nix
+++ b/pkgs/development/python-modules/primp/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "primp";
-  version = "2.0.0";
+  version = "2.0.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,14 +20,14 @@ buildPythonPackage (finalAttrs: {
     owner = "deedy5";
     repo = "primp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5a+L51565v1R29qq9na4R0+HcrFu10ImK2YbODnwm/I=";
+    hash = "sha256-eGVmdW6Npi9tCxeMUhrL5GG3f0FgHo+9fA/+ivH2n1M=";
   };
 
   buildAndTestSubdir = "crates/primp-python";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-TatQkEMLjrdPli+FQUNw4qcqidgI3x5Gq1H7rjxgnYM=";
+    hash = "sha256-V3m7q1Gvv62VIyfJqeeDLUyNUA1FEqgVW4GCQW1+86o=";
   };
 
   nativeBuildInputs = [
