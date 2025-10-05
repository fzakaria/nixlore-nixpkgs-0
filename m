From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] various: remove unused arguments with nixf-diagnose
Date: Sun, 05 Oct 2025 21:47:04 +0000
Message-ID: <448958.patch.9b318451b495@nixpkgs.nixlore.dev>
In-Reply-To: <448958@nixpkgs.nixlore.dev>
References: <448958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448958/commits/9b318451b495280babc7f61173f0d14d19ce3f06
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saman_ttf/package.nix    | 1 -
 pkgs/by-name/sc/scipopt-scip/package.nix | 1 -
 pkgs/by-name/sc/scotty/package.nix       | 1 -
 3 files changed, 3 deletions(-)

diff --git a/pkgs/by-name/sa/saman_ttf/package.nix b/pkgs/by-name/sa/saman_ttf/package.nix
index 931a5d863cbd..7e3e9c0b75a4 100644
--- a/pkgs/by-name/sa/saman_ttf/package.nix
+++ b/pkgs/by-name/sa/saman_ttf/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchurl,
-  unzip,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
diff --git a/pkgs/by-name/sc/scipopt-scip/package.nix b/pkgs/by-name/sc/scipopt-scip/package.nix
index dd09c6713d75..711e2defcc26 100644
--- a/pkgs/by-name/sc/scipopt-scip/package.nix
+++ b/pkgs/by-name/sc/scipopt-scip/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchzip,
   fetchFromGitHub,
   cmake,
   zlib,
diff --git a/pkgs/by-name/sc/scotty/package.nix b/pkgs/by-name/sc/scotty/package.nix
index dced2150fd0e..15ec359d1653 100644
--- a/pkgs/by-name/sc/scotty/package.nix
+++ b/pkgs/by-name/sc/scotty/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchFromSourcehut,
   nix-update-script,
