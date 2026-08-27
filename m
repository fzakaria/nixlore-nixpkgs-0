From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gflanguages: no longer disable tests
Date: Thu, 27 Aug 2026 07:46:06 +0000
Message-ID: <556948.patch.fbc6d0dc6ae7@nixpkgs.nixlore.dev>
In-Reply-To: <556948@nixpkgs.nixlore.dev>
References: <556948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556948/commits/fbc6d0dc6ae7b9ae00f81d7fec256c08fc01c687
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gflanguages/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/gflanguages/default.nix b/pkgs/development/python-modules/gflanguages/default.nix
index 162a8b14f118..8367305b78f9 100644
--- a/pkgs/development/python-modules/gflanguages/default.nix
+++ b/pkgs/development/python-modules/gflanguages/default.nix
@@ -52,12 +52,6 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "gflanguages" ];
 
-  disabledTests = [
-    # AssertionError
-    "test_exemplars_are_in_script"
-    "test_sample_texts_are_in_script"
-  ];
-
   meta = {
     description = "Python library for Google Fonts language metadata";
     homepage = "https://github.com/googlefonts/lang";
