From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_27: 1.27.2 -> 1.27.3
Date: Tue, 20 Oct 2026 12:09:10 +0000
Message-ID: <576376.patch.f49e816f5626@nixpkgs.nixlore.dev>
In-Reply-To: <576376@nixpkgs.nixlore.dev>
References: <576376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576376/commits/f49e816f5626998d0b70d713bd2cdc70d2207c56
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

announcement: https://groups.google.com/g/golang-announce/c/66pojueaQek
changelog: https://go.dev/doc/devel/release#go1.27.minor
diff: https://github.com/golang/go/compare/go1.27.2...go1.27.3
(cherry picked from commit e666c2b24f9fbf7274b4d5caadc1f54cfb0c3dbb)
---
 pkgs/development/compilers/go/1.27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index ed2d68a3c6a9..0bdabbc7b0bb 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.27.2";
+  version = "1.27.3";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-A0ldorpkiU1A9cSZLklFT6eLUGkGBP+Stq//UIG3bmI=";
+    hash = "sha256-bndJA1zzYPBrJXXRYup535/ajvZxiJ5cN1+OUHd/Jrs=";
   };
 
   strictDeps = true;
