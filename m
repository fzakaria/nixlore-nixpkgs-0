From: "Alastair Pharo" <asppsa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] binaryen: remove asppsa from maintainer list
Date: Mon, 23 Mar 2026 11:56:56 +0000
Message-ID: <502559.patch.dcdc6fa9fb4a@nixpkgs.nixlore.dev>
In-Reply-To: <502559@nixpkgs.nixlore.dev>
References: <502559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502559/commits/dcdc6fa9fb4ab165b437a6e96b5156f1aab5454d
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is myself.  I'm unfortunately not able to contribute to this maintenance anymore.

(cherry picked from commit 1e4698c776918100cac25ca150cd132b282a21c5)
---
 pkgs/development/compilers/binaryen/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
index 2da75d6c9dd2..f5277b2d0e33 100644
--- a/pkgs/development/compilers/binaryen/default.nix
+++ b/pkgs/development/compilers/binaryen/default.nix
@@ -85,7 +85,6 @@ stdenv.mkDerivation rec {
     description = "Compiler infrastructure and toolchain library for WebAssembly, in C++";
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
-      asppsa
       willcohen
     ];
     license = lib.licenses.asl20;
