From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mlcroissant: 1.0.21 -> 1.0.22
Date: Wed, 27 Aug 2025 21:39:11 +0000
Message-ID: <437683.patch.8513ff6b952b@nixpkgs.nixlore.dev>
In-Reply-To: <437683@nixpkgs.nixlore.dev>
References: <437683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437683/commits/8513ff6b952bd397979a19f66be0d182231b2da8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mlcommons/croissant/compare/v1.0.21...v1.0.22

Changelog: https://github.com/mlcommons/croissant/releases/tag/v1.0.22
---
 pkgs/development/python-modules/mlcroissant/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mlcroissant/default.nix b/pkgs/development/python-modules/mlcroissant/default.nix
index 510c7d617ace..b4512f183a16 100644
--- a/pkgs/development/python-modules/mlcroissant/default.nix
+++ b/pkgs/development/python-modules/mlcroissant/default.nix
@@ -22,6 +22,7 @@
   # tests
   apache-beam,
   gitpython,
+  librosa,
   pillow,
   pytestCheckHook,
   pyyaml,
@@ -30,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "mlcroissant";
-  version = "1.0.21";
+  version = "1.0.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mlcommons";
     repo = "croissant";
     tag = "v${version}";
-    hash = "sha256-yUAF/NQHz8WUIaIIsqOwTMppl5+EZhURFpHnde9OOpE=";
+    hash = "sha256-uJOxKNrK3eN2wyPFEQr2J4+vZeSK1KPyFDag2jcyWZw=";
   };
 
   sourceRoot = "${src.name}/python/mlcroissant";
@@ -66,6 +67,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     apache-beam
     gitpython
+    librosa
     pillow
     pytestCheckHook
     pyyaml
