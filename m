From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.setuptools-scm: 9.2.2 -> 10.0.5
Date: Sun, 17 May 2026 21:10:14 +0000
Message-ID: <521373.patch.729d33e350be@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/729d33e350be215e02394760f6caa6cea36766ad
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pypa/setuptools_scm/blob/10.0.5/CHANGELOG.md
---
 .../python-modules/setuptools-scm/default.nix          | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools-scm/default.nix b/pkgs/development/python-modules/setuptools-scm/default.nix
index 876eb1e9cbd8..3b855063ad5e 100644
--- a/pkgs/development/python-modules/setuptools-scm/default.nix
+++ b/pkgs/development/python-modules/setuptools-scm/default.nix
@@ -8,8 +8,7 @@
   setuptools,
 
   # dependencies
-  packaging,
-  typing-extensions,
+  vcs-versioning,
 
   # optional-dependencies
   rich,
@@ -17,13 +16,13 @@
 
 buildPythonPackage rec {
   pname = "setuptools-scm";
-  version = "9.2.2";
+  version = "10.0.5";
   pyproject = true;
 
   src = fetchPypi {
     pname = "setuptools_scm";
     inherit version;
-    hash = "sha256-HGdKtGZWhqCIfX4kwDqyXyQgHCE+guponS8+Fp7371c=";
+    hash = "sha256-u7qP51RRbN79AX9EVnIXdebvlmK9eIf7Uq4mgT1IOMM=";
   };
 
   postPatch = null;
@@ -31,9 +30,8 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    packaging
     setuptools
-    typing-extensions
+    vcs-versioning
   ];
 
   optional-dependencies = {
