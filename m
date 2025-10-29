From: "Claude" <noreply@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] Fix nixpkgs formatting issues
Date: Wed, 29 Oct 2025 08:08:25 +0000
Message-ID: <456681.patch.5cd947eb1a83@nixpkgs.nixlore.dev>
In-Reply-To: <456681@nixpkgs.nixlore.dev>
References: <456681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456681/commits/5cd947eb1a834bf710789f8d36fbeb58ba1872fe
X-GitHub-Login: razahussain81238
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Format function arguments to multi-line for better readability
- Remove unnecessary semicolon in installPhase
- Add missing newline at end of file

These changes should resolve CI/CD formatting check failures.
---
 pkgs/by-name/jj/jj-fzf/package.nix | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
index 1e157bd4675d..8d574188dae9 100644
--- a/pkgs/by-name/jj/jj-fzf/package.nix
+++ b/pkgs/by-name/jj/jj-fzf/package.nix
@@ -1,4 +1,19 @@
-{ lib, bashInteractive, coreutils, fetchFromGitHub, fzf, gawk, gnused, jujutsu, makeWrapper, pandoc, python3, stdenv, util-linux, installShellFiles, }
+{
+  lib,
+  bashInteractive,
+  coreutils,
+  fetchFromGitHub,
+  fzf,
+  gawk,
+  gnused,
+  jujutsu,
+  makeWrapper,
+  pandoc,
+  python3,
+  stdenv,
+  util-linux,
+  installShellFiles,
+}
 
 stdenv.mkDerivation rec {
   pname = "jj-fzf";
@@ -59,7 +74,7 @@ stdenv.mkDerivation rec {
 
     # Install helper scripts and libraries to libexec
     install -D -t $out/libexec/jj-fzf preflight.sh version.sh
-    cp -r lib $out/libexec/jj-fzf/;
+    cp -r lib $out/libexec/jj-fzf/
 
     # Install documentation
     installManPage doc/jj-fzf.1
@@ -83,4 +98,4 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ bbigras ];
     platforms = platforms.unix;
   };
-}
\ No newline at end of file
+}
