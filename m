From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonDocs: 3.15.2 -> 3.15.3
Date: Thu, 10 Dec 2026 15:10:51 +0000
Message-ID: <600370.patch.a2c50168680c@nixpkgs.nixlore.dev>
In-Reply-To: <600370@nixpkgs.nixlore.dev>
References: <600370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600370/commits/a2c50168680c086e83a8ccf8550f86c912b24af1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 41b63f08e16dc555d34b723d1f10a96dd94ec272)
---
 .../interpreters/python/cpython/docs/3.15-html.nix          | 6 +++---
 .../interpreters/python/cpython/docs/3.15-texinfo.nix       | 6 +++---
 .../interpreters/python/cpython/docs/3.15-text.nix          | 6 +++---
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix b/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
index 4ef332ceec41..ac16ce92ce6c 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.15-html.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python315-docs-html";
-  version = "3.15.2";
+  version = "3.15.3";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.15.2/python-3.15.2-docs-html.tar.bz2";
-    sha256 = "sha256-zSEVuVmb6GwvYeWHR9aS4jdr2b1DTrhuIzrqaWjcPz4=";
+    url = "https://www.python.org/ftp/python/doc/3.15.3/python-3.15.3-docs-html.tar.bz2";
+    sha256 = "sha256-IO2/71esU3eUrLldwGKJ2PNljcpVgZ8M7l15FRRIkhw=";
   };
   installPhase = ''
     mkdir -p $out/share/doc/python315
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix b/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix
index 04ff4b304ea4..5a18bf423cf2 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.15-texinfo.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python315-docs-texinfo";
-  version = "3.15.2";
+  version = "3.15.3";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.15.2/python-3.15.2-docs-texinfo.tar.bz2";
-    sha256 = "sha256-sh6/1pxeVZXMyUxPCdN/Hw+fAR0ssid5YvUyEb7fUtA=";
+    url = "https://www.python.org/ftp/python/doc/3.15.3/python-3.15.3-docs-texinfo.tar.bz2";
+    sha256 = "sha256-AMi6aMNio6GuUjcm8Ydmsr0MwbSQZNHpfPxI2znR4D4=";
   };
   installPhase = ''
     mkdir -p $out/share/info
diff --git a/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix b/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix
index 79d6fac10060..6cfbfac66676 100644
--- a/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix
+++ b/pkgs/development/interpreters/python/cpython/docs/3.15-text.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation {
   pname = "python315-docs-text";
-  version = "3.15.2";
+  version = "3.15.3";
 
   src = fetchurl {
-    url = "https://www.python.org/ftp/python/doc/3.15.2/python-3.15.2-docs-text.tar.bz2";
-    sha256 = "sha256-sh2VFTSRz4AffVhCTrf5uJ3Jb2Os41zp+0imoGGpNNQ=";
+    url = "https://www.python.org/ftp/python/doc/3.15.3/python-3.15.3-docs-text.tar.bz2";
+    sha256 = "sha256-AO73uRsTxniwrkzl8TbmRvIYA5oVXMow8/PqBoF8gbE=";
   };
   installPhase = ''
     mkdir -p $out/share/doc/python315
