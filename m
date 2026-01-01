From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3.pkgs.paddlex: 3.3.10 -> 3.3.12
Date: Thu, 01 Jan 2026 08:08:39 +0000
Message-ID: <475820.patch.95301f468db4@nixpkgs.nixlore.dev>
In-Reply-To: <475820@nixpkgs.nixlore.dev>
References: <475820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475820/commits/95301f468db41fedc7b095ecafb92245b8180917
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PaddlePaddle/PaddleX/compare/v3.3.10...v3.3.12

Changelog: https://github.com/PaddlePaddle/PaddleX/releases/tag/v3.3.12
---
 pkgs/development/python-modules/paddleocr/default.nix | 8 --------
 pkgs/development/python-modules/paddlex/default.nix   | 4 ++--
 2 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/paddleocr/default.nix b/pkgs/development/python-modules/paddleocr/default.nix
index 286c0686e368..eeed50839f79 100644
--- a/pkgs/development/python-modules/paddleocr/default.nix
+++ b/pkgs/development/python-modules/paddleocr/default.nix
@@ -64,14 +64,6 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  # trying to relax only pymupdf makes the whole build fail
-  pythonRelaxDeps = true;
-  pythonRemoveDeps = [
-    "imgaug"
-    "visualdl"
-    "opencv-contrib-python"
-  ];
-
   dependencies = [
     attrdict
     beautifulsoup4
diff --git a/pkgs/development/python-modules/paddlex/default.nix b/pkgs/development/python-modules/paddlex/default.nix
index e2ae446b69b5..8068b2ff2098 100644
--- a/pkgs/development/python-modules/paddlex/default.nix
+++ b/pkgs/development/python-modules/paddlex/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "paddlex";
-  version = "3.3.10";
+  version = "3.3.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PaddlePaddle";
     repo = "PaddleX";
     tag = "v${version}";
-    hash = "sha256-zP9MogxeKbnWtbMM6Kz6ItmSdqTZN5U6d1GkskFJhsI=";
+    hash = "sha256-IK+Mk2IWrDGCLH3nw5/WR0uPIFBAsb/h4/MMmSlxT9s=";
   };
 
   build-system = [ setuptools ];
