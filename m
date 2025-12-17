From: "Lucien Dufour" <lucien.buchmann@dufour.aero>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.html2pdf4doc: 0.0.21 -> 0.0.25
Date: Wed, 17 Dec 2025 15:03:09 +0000
Message-ID: <471689.patch.ccd728cab6b3@nixpkgs.nixlore.dev>
In-Reply-To: <471689@nixpkgs.nixlore.dev>
References: <471689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471689/commits/ccd728cab6b30cfd76d123d085a0b0cbd68094a7
X-GitHub-Login: LucienDufour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/html2pdf4doc/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/html2pdf4doc/default.nix b/pkgs/development/python-modules/html2pdf4doc/default.nix
index 6f0e02d41fdd..251a6f27981f 100644
--- a/pkgs/development/python-modules/html2pdf4doc/default.nix
+++ b/pkgs/development/python-modules/html2pdf4doc/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  pypdf,
   requests,
   selenium,
   versionCheckHook,
@@ -11,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "html2pdf4doc";
-  version = "0.0.21";
+  version = "0.0.25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mettta";
     repo = "html2pdf4doc_python";
     tag = version;
-    hash = "sha256-cYKbnMVsENA17VsNXjV/funmBPbbrwA6enpIxOZ2sbQ=";
+    hash = "sha256-IE0dWnbCwmkRykAsveYSfcoNeGP+HvgTocQ1+cVE0JE=";
   };
 
   build-system = [
@@ -29,6 +30,7 @@ buildPythonPackage rec {
     requests
     selenium
     webdriver-manager
+    pypdf
   ];
 
   pythonImportsCheck = [ "html2pdf4doc" ];
