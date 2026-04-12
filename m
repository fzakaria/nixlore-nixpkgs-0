From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.md-toc: add atheris
Date: Sun, 12 Apr 2026 23:01:51 +0000
Message-ID: <509412.patch.d383aa090ec8@nixpkgs.nixlore.dev>
In-Reply-To: <509412@nixpkgs.nixlore.dev>
References: <509412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509412/commits/d383aa090ec8c0c38810d9afdb3317c78759ce4c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/md-toc/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/md-toc/default.nix b/pkgs/development/python-modules/md-toc/default.nix
index d012fe6a39c8..38019df40883 100644
--- a/pkgs/development/python-modules/md-toc/default.nix
+++ b/pkgs/development/python-modules/md-toc/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  atheris,
   buildPythonPackage,
   fetchFromGitHub,
   fpyutils,
@@ -22,7 +23,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  dependencies = [ fpyutils ];
+  dependencies = [
+    atheris
+    fpyutils
+  ];
 
   nativeCheckInputs = [
     pyfakefs
