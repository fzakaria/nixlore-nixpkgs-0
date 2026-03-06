From: "Alastair Pharo" <asppsa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binaryen: remove asppsa from maintainer list
Date: Fri, 06 Mar 2026 07:00:36 +0000
Message-ID: <497119.patch.1e4698c77691@nixpkgs.nixlore.dev>
In-Reply-To: <497119@nixpkgs.nixlore.dev>
References: <497119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497119/commits/1e4698c776918100cac25ca150cd132b282a21c5
X-GitHub-Login: asppsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is myself.  I'm unfortunately not able to contribute to this maintenance anymore.
---
 pkgs/development/compilers/binaryen/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
index 5955fea3e628..6826c2ab2d51 100644
--- a/pkgs/development/compilers/binaryen/default.nix
+++ b/pkgs/development/compilers/binaryen/default.nix
@@ -97,7 +97,6 @@ stdenv.mkDerivation rec {
     description = "Compiler infrastructure and toolchain library for WebAssembly, in C++";
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
-      asppsa
       willcohen
     ];
     license = lib.licenses.asl20;
