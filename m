From: "Ben Mayer" <info@leocodes.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.reportlab: 4.4.1 -> 4.4.3
Date: Tue, 29 Jul 2025 12:19:04 +0000
Message-ID: <429340.patch.f996b4b0da54@nixpkgs.nixlore.dev>
In-Reply-To: <429340@nixpkgs.nixlore.dev>
References: <429340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429340/commits/f996b4b0da542351f16d368a99dab59e86cbfd73
X-GitHub-Login: Libadoxon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/reportlab/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reportlab/default.nix b/pkgs/development/python-modules/reportlab/default.nix
index 04d6fada9d2d..237417988180 100644
--- a/pkgs/development/python-modules/reportlab/default.nix
+++ b/pkgs/development/python-modules/reportlab/default.nix
@@ -4,6 +4,7 @@
   chardet,
   fetchPypi,
   freetype,
+  charset-normalizer,
   pillow,
   setuptools,
   python,
@@ -17,7 +18,7 @@ let
 in
 buildPythonPackage rec {
   pname = "reportlab";
-  version = "4.4.1";
+  version = "4.4.3";
   pyproject = true;
 
   # See https://bitbucket.org/pypy/compatibility/wiki/reportlab%20toolkit
@@ -25,7 +26,7 @@ buildPythonPackage rec {
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-X5ufwLekjokSwlzPadJrgpgKsNpxjk9YP6cg6Pj1Bz8=";
+    hash = "sha256-BzsJddq2lTas0yUYWOawUk7T4IfnHx0NGJWstQrPnHs=";
   };
 
   postPatch = ''
@@ -46,6 +47,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     chardet
     pillow
+    charset-normalizer
   ];
 
   checkPhase = ''
