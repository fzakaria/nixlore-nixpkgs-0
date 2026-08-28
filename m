From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.primp: 1.3.1 -> 2.0.0
Date: Fri, 28 Aug 2026 07:30:37 +0000
Message-ID: <557277.patch.846d73a523db@nixpkgs.nixlore.dev>
In-Reply-To: <557277@nixpkgs.nixlore.dev>
References: <557277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557277/commits/846d73a523dba5b75471b89ddaf75236513848a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/primp/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/primp/default.nix b/pkgs/development/python-modules/primp/default.nix
index ad95867fd8f4..176b6f35d903 100644
--- a/pkgs/development/python-modules/primp/default.nix
+++ b/pkgs/development/python-modules/primp/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "primp";
-  version = "1.3.1";
+  version = "2.0.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,14 +20,14 @@ buildPythonPackage (finalAttrs: {
     owner = "deedy5";
     repo = "primp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VNb/U68NXmfH7eY8JOEk0z2yOUD4R/kFI1IShWS0pU4=";
+    hash = "sha256-5a+L51565v1R29qq9na4R0+HcrFu10ImK2YbODnwm/I=";
   };
 
   buildAndTestSubdir = "crates/primp-python";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-fnOCsxR0/6AnVO7n2M92WIA6kbyOkI6fwQh5QLnsxSc=";
+    hash = "sha256-TatQkEMLjrdPli+FQUNw4qcqidgI3x5Gq1H7rjxgnYM=";
   };
 
   nativeBuildInputs = [
