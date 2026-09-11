From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bambi: 0.20.0 -> 0.21.0
Date: Fri, 11 Sep 2026 08:54:50 +0000
Message-ID: <562217.patch.d5c2847358df@nixpkgs.nixlore.dev>
In-Reply-To: <562217@nixpkgs.nixlore.dev>
References: <562217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562217/commits/d5c2847358df6c1d853e6d940401a54a59cda5b1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bambinos/bambi/compare/0.20.0...0.21.0

Changelog: https://github.com/bambinos/bambi/releases/tag/0.21.0
---
 pkgs/development/python-modules/bambi/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index 4111bab8b64e..77c26e40b298 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -22,13 +22,14 @@
   # tests
   blackjax,
   numpyro,
+  pytest-mock,
   pytestCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "bambi";
-  version = "0.20.0";
+  version = "0.21.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -36,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "bambinos";
     repo = "bambi";
     tag = finalAttrs.version;
-    hash = "sha256-eTqqcVP+ucQ2Sv9mTyMOUdmYYX0pkrsH76DGQKPGO0k=";
+    hash = "sha256-1+NtsjGjVJLVqKD84IqpOoS2btON3hpHM2YI/pqmEN8=";
   };
 
   build-system = [
@@ -70,6 +71,7 @@ buildPythonPackage (finalAttrs: {
     # bayeux-ml
     blackjax
     numpyro
+    pytest-mock
     pytestCheckHook
     writableTmpDirAsHomeHook
   ];
