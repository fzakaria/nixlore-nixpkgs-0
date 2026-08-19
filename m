From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] go_1_27: 1.27rc2 -> 1.27rc3
Date: Wed, 19 Aug 2026 00:02:53 +0000
Message-ID: <554120.patch.37b50c9e125a@nixpkgs.nixlore.dev>
In-Reply-To: <554120@nixpkgs.nixlore.dev>
References: <554120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554120/commits/37b50c9e125aaca69122f818847424da44901748
X-GitHub-Login: isolatedwebappdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://groups.google.com/g/golang-announce/c/6X8FgujJjUU
(cherry picked from commit b27a12e4e2d583e6c9cea4fda66722fe90df442f)
---
 pkgs/development/compilers/go/1.27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index 3a553d29a1c5..b6a0efa1040e 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.27rc2";
+  version = "1.27rc3";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-hg/XowsoXuFqKuDsXURBy0fEiHKgowy2DK40iUf0iiU=";
+    hash = "sha256-6eIO3RcgCV+RCWluljpmBp0/bUjQDrk4jIiM4GYx31w=";
   };
 
   strictDeps = true;
