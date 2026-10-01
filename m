From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonDocs: 3.14.7 -> 3.14.8
Date: Thu, 01 Oct 2026 10:04:24 +0000
Message-ID: <568971.patch.ac3e9e72bd8d@nixpkgs.nixlore.dev>
In-Reply-To: <568971@nixpkgs.nixlore.dev>
References: <568971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568971/commits/ac3e9e72bd8de68fd1a11beda3c4df3e55cc6cd0
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/docs/3.14-html.nix          | 6 +++---
 .../interpreters/python/cpython/docs/3.14-texinfo.nix       | 6 +++---
 .../interpreters/python/cpython/docs/3.14-text.nix          | 6 +++---
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/docs/3.14-html.nix b/pkgs/development/interpreters/python/cpython/docs/3.14-html.nix
index 3791213f40a1..9fd38c1dbb5f 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.14-html.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.14-html.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python314-docs-html";
-  version = "3.14.7";
+  version = "3.14.8";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.14.7/python-3.14.7-docs-html.tar.bz2";
-    sha256 = "sha256-1IS3hOw1xXdsX/VfgfqYS1JRo4tTKyS7AOQxSL1z/+k=";
+    url = "https://www.python.org/ftp/python/doc/3.14.8/python-3.14.8-docs-html.tar.bz2";
+    sha256 = "sha256-+6/XHOClP7P9hMtWq2YOgTh6iGvT+tqJhkekN7lCxT0=";
   };
   installPhase = ''
     mkdir -p $out/share/doc/python314
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix b/pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix
index 44c1e6087085..5650e9abf695 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.14-texinfo.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python314-docs-texinfo";
-  version = "3.14.7";
+  version = "3.14.8";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.14.7/python-3.14.7-docs-texinfo.tar.bz2";
-    sha256 = "sha256-FezukFw4rQTPbc8CUB1Afn3VgEDCvgaZAUGp+wv7AmI=";
+    url = "https://www.python.org/ftp/python/doc/3.14.8/python-3.14.8-docs-texinfo.tar.bz2";
+    sha256 = "sha256-xSzL8/kZRFhsaqpFDAtI5G6cGEuB8Q1tqeuUtVRiGPY=";
   };
   installPhase = ''
     mkdir -p $out/share/info
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.14-text.nix b/pkgs/development/interpreters/python/cpython/docs/3.14-text.nix
index b5496fb67648..21b857a816d6 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.14-text.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.14-text.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python314-docs-text";
-  version = "3.14.7";
+  version = "3.14.8";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.14.7/python-3.14.7-docs-text.tar.bz2";
-    sha256 = "sha256-CTat/lWLaXZ/50nMy/mddBxMG8CS13g6pGW2V0jRMoo=";
+    url = "https://www.python.org/ftp/python/doc/3.14.8/python-3.14.8-docs-text.tar.bz2";
+    sha256 = "sha256-gZe6uz50Mb/eCpy3lnNZb38jArG4P6B3taEtLsjRDr8=";
   };
   installPhase = ''
     mkdir -p $out/share/doc/python314
