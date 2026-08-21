From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dart: drop unused inputs
Date: Fri, 21 Aug 2026 15:37:23 +0000
Message-ID: <555106.patch.50b641fd7394@nixpkgs.nixlore.dev>
In-Reply-To: <555106@nixpkgs.nixlore.dev>
References: <555106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555106/commits/50b641fd7394c7e03b386f33e37b57024637ff0f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/source/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
index 456d697d8102..78fc2821b901 100644
--- a/pkgs/development/compilers/dart/source/default.nix
+++ b/pkgs/development/compilers/dart/source/default.nix
@@ -1,5 +1,4 @@
 {
-  bintools,
   buildPackages,
   callPackage,
   cacert,
@@ -8,7 +7,6 @@
   debug ? false,
   fetchurl,
   fetchpatch,
-  gn,
   gitMinimal,
   gitSetupHook,
   icu,
@@ -19,10 +17,7 @@
   pkg-config,
   python312,
   ripgrep,
-  runCommand,
-  samurai,
   stdenv,
-  versionCheckHook,
   writableTmpDirAsHomeHook,
   writeShellScript,
   writeText,
