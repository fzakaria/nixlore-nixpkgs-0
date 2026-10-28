From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylance: 14.0.0 -> 14.0.1
Date: Wed, 28 Oct 2026 09:36:41 +0000
Message-ID: <579985.patch.709858b3dffd@nixpkgs.nixlore.dev>
In-Reply-To: <579985@nixpkgs.nixlore.dev>
References: <579985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579985/commits/709858b3dffdf4cc966f8a30811584233aa2ce25
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lance-format/lance/compare/v14.0.0...v14.0.1

Changelog: https://github.com/lance-format/lance/releases/tag/v14.0.1
---
 pkgs/development/python-modules/pylance/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
index 7432de667fc9..733c88f79c4e 100644
--- a/pkgs/development/python-modules/pylance/default.nix
+++ b/pkgs/development/python-modules/pylance/default.nix
@@ -37,7 +37,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylance";
-  version = "14.0.0";
+  version = "14.0.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     owner = "lancedb";
     repo = "lance";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-44R8EEeLD4L7HEr6elHbFAr0647oVpOy78O6TAYczmg=";
+    hash = "sha256-jq/IxDX/wCJJC8UGX8DRMhEqlDUzt1bsdYDUwaPzb5A=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python";
@@ -57,7 +57,7 @@ buildPythonPackage (finalAttrs: {
       src
       sourceRoot
       ;
-    hash = "sha256-rkyD5Y0bFuwVcoey3mnAB3JGdIsVK8ENTqZH2EjwFZk=";
+    hash = "sha256-fKlCE50hAsMGB3v2tV+HOQ3BrDDBLALdDc5Ooj/BOqM=";
   };
 
   # `lance-linalg`'s AVX-512 VNNI u8-distance kernels call `_mm512_dpbusd_epi32` /
