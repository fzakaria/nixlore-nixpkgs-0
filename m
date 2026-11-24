From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esptool: 5.6.0 -> 5.7.0
Date: Tue, 24 Nov 2026 00:04:54 +0000
Message-ID: <592333.patch.01bf1bebb6a9@nixpkgs.nixlore.dev>
In-Reply-To: <592333@nixpkgs.nixlore.dev>
References: <592333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592333/commits/01bf1bebb6a9d6a2d86082505b4fbaa0eb4469ad
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/espressif/esptool/compare/v5.6.0...v5.7.0

Changelog: https://github.com/espressif/esptool/blob/v5.7.0/CHANGELOG.md
---
 pkgs/by-name/es/esptool/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esptool/package.nix b/pkgs/by-name/es/esptool/package.nix
index 1e36c6f4ae17..a8ff9b4c064a 100644
--- a/pkgs/by-name/es/esptool/package.nix
+++ b/pkgs/by-name/es/esptool/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "esptool";
-  version = "5.6.0";
+  version = "5.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "espressif";
     repo = "esptool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zVK9JoeObfl+Nii4mRC1mZbqDhEvufCFe0mqj24oRd0=";
+    hash = "sha256-SE4BPR2iNk/KwbRcdtdmNZKbmk9RUw5MVvPpRVNSU0A=";
   };
 
   postPatch = ''
@@ -86,6 +86,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     [
       addBinToPathHook
       pyelftools
+      pytest-rerunfailures
       pytestCheckHook
       requests
       softhsm
