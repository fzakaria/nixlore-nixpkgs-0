From: "Ross Donaldson" <rdonaldson@squarespace.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update Golang 1.25.1 -> 1.25.2
Date: Thu, 09 Oct 2025 18:06:10 +0000
Message-ID: <450381.patch.753c31465338@nixpkgs.nixlore.dev>
In-Reply-To: <450381@nixpkgs.nixlore.dev>
References: <450381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450381/commits/753c31465338566eacd119f6e007dd35ea416a70
X-GitHub-Login: rectangular-zone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.25.2 was just released, and addresses a number of CVEs in 1.25.1:

https://groups.google.com/g/golang-announce/c/4Emdl2iQ_bI?pli=1

This commit updates the go binary from 1.25.1 to 1.25.2.
---
 pkgs/development/compilers/go/1.25.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.25.nix b/pkgs/development/compilers/go/1.25.nix
index b25f60b3d5ae..0908ef39dec9 100644
--- a/pkgs/development/compilers/go/1.25.nix
+++ b/pkgs/development/compilers/go/1.25.nix
@@ -28,11 +28,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.25.1";
+  version = "1.25.2";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-0BDBCc7pTYDv5oHqtGvepJGskGv0ZYPDLp8NuwvRpZQ=";
+    hash = "sha256-NxEUDPuH/Oj3oT982GDfBB5sEvdhD0DKxuxvorZeluQ=";
   };
 
   strictDeps = true;
