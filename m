From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pyroaring: 1.0.2 -> 1.0.3
Date: Wed, 12 Nov 2025 23:04:38 +0000
Message-ID: <461070.patch.1d322f3da100@nixpkgs.nixlore.dev>
In-Reply-To: <461070@nixpkgs.nixlore.dev>
References: <461070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461070/commits/1d322f3da100a5969062ea55b13dd415304aef20
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a0d07454dfd46d18524261e0879d449482f517ab)
---
 pkgs/development/python-modules/pyroaring/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
index 2088778cd0fd..b997ac439d07 100644
--- a/pkgs/development/python-modules/pyroaring/default.nix
+++ b/pkgs/development/python-modules/pyroaring/default.nix
@@ -10,21 +10,16 @@
 
 buildPythonPackage rec {
   pname = "pyroaring";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Ezibenroc";
     repo = "PyRoaringBitMap";
     tag = version;
-    hash = "sha256-g+xpQ2DuVn8b0DiIOY69QOH6iwOYHG4bltX1zbDemdI=";
+    hash = "sha256-of4BuTHtIIwdpWUm0d9CByWc8YiaxXNQ1oDXUZYWRjU=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "cython>=3.0.2,<3.1.0" "cython"
-  '';
-
   build-system = [
     cython
     setuptools
