From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] python3Packages.curated-tokenizers: pin to cython 3.2
Date: Thu, 08 Oct 2026 18:09:37 +0000
Message-ID: <571813.patch.8b17a6dffd8d@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/8b17a6dffd8d983ad902266612ad55bcbe23f944
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/curated-tokenizers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/curated-tokenizers/default.nix b/pkgs/development/python-modules/curated-tokenizers/default.nix
index fd4a4888bca7..9651e6c82544 100644
--- a/pkgs/development/python-modules/curated-tokenizers/default.nix
+++ b/pkgs/development/python-modules/curated-tokenizers/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  cython,
+  cython_3_2,
   setuptools,
   regex,
   pytestCheckHook,
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   '';
 
   build-system = [
-    cython
+    cython_3_2
     setuptools
   ];
 
