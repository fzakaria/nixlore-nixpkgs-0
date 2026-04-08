From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.charset-normalizer: 3.4.4 -> 3.4.7
Date: Wed, 08 Apr 2026 21:36:23 +0000
Message-ID: <508075.patch.f72cd5008e11@nixpkgs.nixlore.dev>
In-Reply-To: <508075@nixpkgs.nixlore.dev>
References: <508075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508075/commits/f72cd5008e110688f07ab30c15fab1b938412e32
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jawah/charset_normalizer/blob/3.4.7/CHANGELOG.md
---
 .../python-modules/charset-normalizer/default.nix        | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/charset-normalizer/default.nix b/pkgs/development/python-modules/charset-normalizer/default.nix
index 577e1f3d105f..74d55c5045e5 100644
--- a/pkgs/development/python-modules/charset-normalizer/default.nix
+++ b/pkgs/development/python-modules/charset-normalizer/default.nix
@@ -12,21 +12,16 @@
 
 buildPythonPackage rec {
   pname = "charset-normalizer";
-  version = "3.4.4";
+  version = "3.4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "charset_normalizer";
     tag = version;
-    hash = "sha256-MtSBKG8bXUsgEPyXxMRBPPFI8mfuIETy6UVshe7yqGg=";
+    hash = "sha256-dOdJ4f98smCYdskp3BwtQG6aOyK+2a73+x580FKRWDk=";
   };
 
-  postPatch = ''
-    substituteInPlace _mypyc_hook/backend.py \
-      --replace-fail "mypy>=1.4.1,<=1.18.2" "mypy"
-  '';
-
   build-system = [
     setuptools
   ]
