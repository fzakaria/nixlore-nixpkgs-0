From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.uharfbuzz: 0.51.1 -> 0.53.2
Date: Sat, 14 Feb 2026 19:08:49 +0000
Message-ID: <490477.patch.a33553232aa3@nixpkgs.nixlore.dev>
In-Reply-To: <490477@nixpkgs.nixlore.dev>
References: <490477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490477/commits/a33553232aa3ccf4efd3d13ca0e88833db7a40ed
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/uharfbuzz/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/uharfbuzz/default.nix b/pkgs/development/python-modules/uharfbuzz/default.nix
index 6579fe9fc7bd..b561db482b80 100644
--- a/pkgs/development/python-modules/uharfbuzz/default.nix
+++ b/pkgs/development/python-modules/uharfbuzz/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "uharfbuzz";
-  version = "0.51.1";
+  version = "0.53.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -19,14 +19,9 @@ buildPythonPackage rec {
     repo = "uharfbuzz";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-mVxG0unTjMjb0/6w58Py+TARw8YmOWljTlQQwUEdMpg=";
+    hash = "sha256-EY5jAzcAHY4lmGsitVFtFMijEfAaSCifCjkdJhU2N1g=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools >= 36.4, < 72.2" setuptools
-  '';
-
   build-system = [
     cython
     pkgconfig
