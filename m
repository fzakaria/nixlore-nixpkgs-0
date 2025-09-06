From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozart: pin boost to boost183
Date: Sat, 06 Sep 2025 10:56:52 +0000
Message-ID: <440643.patch.501a82e406ed@nixpkgs.nixlore.dev>
In-Reply-To: <440643@nixpkgs.nixlore.dev>
References: <440643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440643/commits/501a82e406edc1c91f2df08e1cb5f051715cf1f0
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package has not been building correctly for a while.
This is the last version of boost that mozart will build against with
the current source.
---
 pkgs/development/compilers/mozart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/mozart/default.nix b/pkgs/development/compilers/mozart/default.nix
index 41604a27a8ad..88736dffdeec 100644
--- a/pkgs/development/compilers/mozart/default.nix
+++ b/pkgs/development/compilers/mozart/default.nix
@@ -5,7 +5,7 @@
   cmake,
   unzip,
   makeWrapper,
-  boost,
+  boost183,
   llvmPackages,
   gmp,
   emacs,
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
   '';
 
   buildInputs = [
-    boost
+    boost183
     gmp
     emacs
     jre_headless
