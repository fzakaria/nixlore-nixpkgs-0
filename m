From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart: 3.14.0 -> 3.14.1
Date: Tue, 24 Nov 2026 21:26:26 +0000
Message-ID: <592708.patch.9e1b7471eb6c@nixpkgs.nixlore.dev>
In-Reply-To: <592708@nixpkgs.nixlore.dev>
References: <592708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592708/commits/9e1b7471eb6c1fa8d5851541b07bac8263ce058f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dart/source/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/dart/source/default.nix b/pkgs/development/compilers/dart/source/default.nix
index 0371fb0b4375..fe1cbb1acd83 100644
--- a/pkgs/development/compilers/dart/source/default.nix
+++ b/pkgs/development/compilers/dart/source/default.nix
@@ -23,7 +23,7 @@
 }:
 
 let
-  version = "3.14.0";
+  version = "3.14.1";
 
   tools = callPackage ../../flutter/engine/tools.nix { inherit (stdenv) hostPlatform buildPlatform; };
 
@@ -74,7 +74,7 @@ let
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-e1I/QRomhosp0fzBHhvjabn6275smSFsNJGVdV7/TOI=";
+    outputHash = "sha256-uLZKzNnpNdPDOf//c5Wa3rqqs6N/BILhR7qByDqFBaA=";
 
     buildCommand = ''
       mkdir source
