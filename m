From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonDocs: 3.15.0 -> 3.15.1
Date: Thu, 22 Oct 2026 06:28:31 +0000
Message-ID: <577205.patch.9a5f769ba057@nixpkgs.nixlore.dev>
In-Reply-To: <577205@nixpkgs.nixlore.dev>
References: <577205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577205/commits/9a5f769ba057c6ee8b699de410a2dec11d8fe73c
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/docs/3.15-html.nix          | 6 +++---
 .../interpreters/python/cpython/docs/3.15-texinfo.nix       | 6 +++---
 .../interpreters/python/cpython/docs/3.15-text.nix          | 6 +++---
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix b/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
index f05fa8a4ad06..31f855257cac 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python315-docs-html";
-  version = "3.15.0";
+  version = "3.15.1";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.15.0/python-3.15.0-docs-html.tar.bz2";
-    sha256 = "sha256-jJE8LrZaFEQCw/aS3h/LDMeebauP+W9ASIBIbHUnfIQ=";
+    url = "https://www.python.org/ftp/python/doc/3.15.1/python-3.15.1-docs-html.tar.bz2";
+    sha256 = "sha256-ni1iRohFopk0ocM5JP0XQgs730I38ipn5URq7Rd1Ga4=";
   };
   installPhase = ''
     mkdir -p $out/share/doc/python315
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix b/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix
index d685b47bbd83..6282965d1938 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python315-docs-texinfo";
-  version = "3.15.0";
+  version = "3.15.1";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.15.0/python-3.15.0-docs-texinfo.tar.bz2";
-    sha256 = "sha256-i29rSfsJphTqhk1c4gNg75mYhyZOoUgCJ46KOMS8m3U=";
+    url = "https://www.python.org/ftp/python/doc/3.15.1/python-3.15.1-docs-texinfo.tar.bz2";
+    sha256 = "sha256-88SjySgcXxo1eDBbZtzmkZLXf6fVGCL6eRqQaHm+sNQ=";
   };
   installPhase = ''
     mkdir -p $out/share/info
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix b/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix
index 42126888f367..20d98a4a8d34 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python315-docs-text";
-  version = "3.15.0";
+  version = "3.15.1";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.15.0/python-3.15.0-docs-text.tar.bz2";
-    sha256 = "sha256-sr6guluV3vr7VXq4QKQn/xntrGaJZFzfI27G1ubSAPY=";
+    url = "https://www.python.org/ftp/python/doc/3.15.1/python-3.15.1-docs-text.tar.bz2";
+    sha256 = "sha256-3cdWqho0fsBVfSEU6Lq2wG072e4BApWbx5WD2egR7dQ=";
   };
   installPhase = ''
     mkdir -p $out/share/doc/python315
