From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] x2t: use grunt-cli
Date: Thu, 18 Dec 2025 15:15:50 +0000
Message-ID: <472069.patch.0b43bebbdb10@nixpkgs.nixlore.dev>
In-Reply-To: <472069@nixpkgs.nixlore.dev>
References: <472069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472069/commits/0b43bebbdb10beedb6e6457df964249d1456e81d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x2t/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/x2/x2t/package.nix b/pkgs/by-name/x2/x2t/package.nix
index 4201f07ecbc7..098ebb24eaaf 100644
--- a/pkgs/by-name/x2/x2t/package.nix
+++ b/pkgs/by-name/x2/x2t/package.nix
@@ -14,7 +14,6 @@
   jdk,
   lib,
   nodejs,
-  nodePackages,
   # needs to be static and built with MD2 support!
   openssl,
   pkg-config,
@@ -23,6 +22,7 @@
   stdenv,
   writeScript,
   x2t,
+  grunt-cli,
 }:
 
 let
@@ -149,7 +149,7 @@ let
     nativeBuildInputs = [
       autoconf
       automake
-      nodePackages.grunt-cli
+      grunt-cli
     ];
 
     dontNpmBuild = true;
@@ -189,7 +189,7 @@ let
     dontNpmBuild = true;
 
     nativeBuildInputs = [
-      nodePackages.grunt-cli
+      grunt-cli
       jdk
     ];
 
