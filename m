From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyroaring: 1.0.2 -> 1.0.3
Date: Thu, 09 Oct 2025 14:59:08 +0000
Message-ID: <450330.patch.a0d07454dfd4@nixpkgs.nixlore.dev>
In-Reply-To: <450330@nixpkgs.nixlore.dev>
References: <450330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450330/commits/a0d07454dfd46d18524261e0879d449482f517ab
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyroaring/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pyroaring/default.nix b/pkgs/development/python-modules/pyroaring/default.nix
index 25195278efe9..5e3c55ad477c 100644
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
