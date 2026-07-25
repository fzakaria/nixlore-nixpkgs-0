From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s9fes: 20181205 -> 20250812
Date: Sat, 25 Jul 2026 12:41:09 +0000
Message-ID: <545593.patch.630eec83ce5d@nixpkgs.nixlore.dev>
In-Reply-To: <545593@nixpkgs.nixlore.dev>
References: <545593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545593/commits/630eec83ce5d9853df43a19f40b5e3a89ce16a3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s9/s9fes/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/s9/s9fes/package.nix b/pkgs/by-name/s9/s9fes/package.nix
index 3a2cb857c5c0..8d72f27e9ad0 100644
--- a/pkgs/by-name/s9/s9fes/package.nix
+++ b/pkgs/by-name/s9/s9fes/package.nix
@@ -12,11 +12,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "s9fes";
-  version = "20181205";
+  version = "20250812";
 
   src = fetchurl {
     url = "https://www.t3x.org/s9fes/s9fes-${finalAttrs.version}.tgz";
-    sha256 = "sha256-Lp/akaDy3q4FmIE6x0fj9ae/SOD7tdsmzy2xdcCh13o=";
+    sha256 = "sha256-M9jaOeH9Sjy06pGMV7COaSY9oMQC+8GmlGpVnY0JAa0=";
   };
 
   # Fix cross-compilation
@@ -37,14 +37,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   enableParallelBuilding = true;
-  # ...-bash-5.2-p15/bin/bash: line 1: ...-s9fes-20181205/bin/s9help: No such file or directory
+  # ...-bash-5.2-p15/bin/bash: line 1: ...-s9fes-20250812/bin/s9help: No such file or directory
   # make: *** [Makefile:157: install-util] Error 1
   enableParallelInstalling = false;
 
   meta = {
     description = "Scheme 9 From Empty Space, an interpreter for R4RS Scheme";
     homepage = "http://www.t3x.org/s9fes/index.html";
-    license = lib.licenses.publicDomain;
+    license = lib.licenses.bsd0;
     maintainers = with lib.maintainers; [ siraben ];
     platforms = lib.platforms.unix;
   };
