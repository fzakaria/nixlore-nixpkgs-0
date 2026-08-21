From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spacy-pkuseg: update description, sort
Date: Fri, 21 Aug 2026 22:43:30 +0000
Message-ID: <555228.patch.5d4a7a940d1b@nixpkgs.nixlore.dev>
In-Reply-To: <555228@nixpkgs.nixlore.dev>
References: <555228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555228/commits/5d4a7a940d1b0d699020988afd1194202fedf3e6
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spacy-pkuseg/default.nix            | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/spacy-pkuseg/default.nix b/pkgs/development/python-modules/spacy-pkuseg/default.nix
index effa571b159e..42681ad3bea7 100644
--- a/pkgs/development/python-modules/spacy-pkuseg/default.nix
+++ b/pkgs/development/python-modules/spacy-pkuseg/default.nix
@@ -19,10 +19,6 @@ buildPythonPackage rec {
     hash = "sha256-tIB4d1r/80kUN1NE1W9wo37ARBiMyuzj9wgG/TIqR+s=";
   };
 
-  # Does not seem to have actual tests, but unittest discover
-  # recognizes some non-tests as tests and fails.
-  doCheck = false;
-
   build-system = [
     cython
     numpy
@@ -34,10 +30,14 @@ buildPythonPackage rec {
     srsly
   ];
 
+  # Does not seem to have actual tests, but unittest discover
+  # recognizes some non-tests as tests and fails.
+  doCheck = false;
+
   pythonImportsCheck = [ "spacy_pkuseg" ];
 
   meta = {
-    description = "Toolkit for multi-domain Chinese word segmentation (spaCy fork)";
+    description = "Chinese word segmentation toolkit for spaCy (fork of pkuseg-python)";
     homepage = "https://github.com/explosion/spacy-pkuseg";
     license = lib.licenses.mit;
     maintainers = [ ];
