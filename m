From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonDocs: 3.15.1 -> 3.15.2
Date: Sat, 31 Oct 2026 00:46:20 +0000
Message-ID: <581209.patch.448d5637ed74@nixpkgs.nixlore.dev>
In-Reply-To: <581209@nixpkgs.nixlore.dev>
References: <581209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581209/commits/448d5637ed749a3fa35dd9e93ff0b7f7679629e0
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
index 31f855257cac..4ef332ceec41 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python315-docs-html";
-  version = "3.15.1";
+  version = "3.15.2";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.15.1/python-3.15.1-docs-html.tar.bz2";
-    sha256 = "sha256-ni1iRohFopk0ocM5JP0XQgs730I38ipn5URq7Rd1Ga4=";
+    url = "https://www.python.org/ftp/python/doc/3.15.2/python-3.15.2-docs-html.tar.bz2";
+    sha256 = "sha256-zSEVuVmb6GwvYeWHR9aS4jdr2b1DTrhuIzrqaWjcPz4=";
   };
   installPhase = ''
     mkdir -p $out/share/doc/python315
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix b/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix
index 6282965d1938..04ff4b304ea4 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python315-docs-texinfo";
-  version = "3.15.1";
+  version = "3.15.2";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.15.1/python-3.15.1-docs-texinfo.tar.bz2";
-    sha256 = "sha256-88SjySgcXxo1eDBbZtzmkZLXf6fVGCL6eRqQaHm+sNQ=";
+    url = "https://www.python.org/ftp/python/doc/3.15.2/python-3.15.2-docs-texinfo.tar.bz2";
+    sha256 = "sha256-sh6/1pxeVZXMyUxPCdN/Hw+fAR0ssid5YvUyEb7fUtA=";
   };
   installPhase = ''
     mkdir -p $out/share/info
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix b/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix
index 20d98a4a8d34..79d6fac10060 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python315-docs-text";
-  version = "3.15.1";
+  version = "3.15.2";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.15.1/python-3.15.1-docs-text.tar.bz2";
-    sha256 = "sha256-3cdWqho0fsBVfSEU6Lq2wG072e4BApWbx5WD2egR7dQ=";
+    url = "https://www.python.org/ftp/python/doc/3.15.2/python-3.15.2-docs-text.tar.bz2";
+    sha256 = "sha256-sh2VFTSRz4AffVhCTrf5uJ3Jb2Os41zp+0imoGGpNNQ=";
   };
   installPhase = ''
     mkdir -p $out/share/doc/python315
