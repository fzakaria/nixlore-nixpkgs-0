From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libreoffice: unpin python
Date: Fri, 10 Oct 2025 10:04:51 +0000
Message-ID: <450634.patch.f2cdaba38bea@nixpkgs.nixlore.dev>
In-Reply-To: <450634@nixpkgs.nixlore.dev>
References: <450634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450634/commits/f2cdaba38beaed31cb520cab4e7105170df4c6ec
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/libreoffice/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 11d1711c0ed7..963ec5b2b5cc 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -6,7 +6,7 @@
   fetchpatch2,
   lib,
   pam,
-  python311,
+  python3,
   libxslt,
   perl,
   perlPackages,
@@ -367,7 +367,7 @@ stdenv.mkDerivation (finalAttrs: {
     perlPackages.ArchiveZip
     perlPackages.IOCompress
     pkg-config
-    python311
+    python3
     unzip
     zip
   ]
@@ -464,7 +464,7 @@ stdenv.mkDerivation (finalAttrs: {
       pam
       poppler
       libpq
-      python311
+      python3
       sane-backends
       unixODBC
       util-linux
@@ -679,7 +679,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     inherit srcs;
     jdk = if withJava then jre' else null;
-    python = python311; # for unoconv
+    python = python3; # for unoconv
     updateScript = [
       ./update.sh
       # Pass it this file name as argument
