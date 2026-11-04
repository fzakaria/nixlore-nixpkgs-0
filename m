From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncdu: 2.11.1 -> 2.12.0
Date: Wed, 04 Nov 2026 10:00:11 +0000
Message-ID: <583123.patch.c60a6ab76071@nixpkgs.nixlore.dev>
In-Reply-To: <583123@nixpkgs.nixlore.dev>
References: <583123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583123/commits/c60a6ab7607109e04b74793da20172506e54089c
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/BratishkaErik/ncdu/releases/v2.12.0
Diff: https://github.com/BratishkaErik/ncdu/compare/v2.11.1...v2.12.0
---
 pkgs/by-name/nc/ncdu/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nc/ncdu/package.nix b/pkgs/by-name/nc/ncdu/package.nix
index c923a63a566e..7adc3e360ab7 100644
--- a/pkgs/by-name/nc/ncdu/package.nix
+++ b/pkgs/by-name/nc/ncdu/package.nix
@@ -4,7 +4,7 @@
   ncurses,
   fetchFromGitHub,
   pkg-config,
-  zig_0_16,
+  zig_0_17,
   nix-update-script,
   zstd,
   installShellFiles,
@@ -13,18 +13,18 @@
 }:
 
 let
-  zig = zig_0_16;
+  zig = zig_0_17;
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ncdu";
-  version = "2.11.1";
+  version = "2.12.0";
 
   src = fetchFromGitHub {
     owner = "BratishkaErik";
     repo = "ncdu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Fd7Drw+7vygY9t75B3O0inZPhiGAeUgmpLyq3ymbFSU=";
+    hash = "sha256-GjwOL95wjerAcuURzX2McmP5djsRktpzPuH7v7TCFNU=";
   };
 
   __structuredAttrs = true;
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) pname version src;
     fetchAll = true;
-    hash = "sha256-plS7YUHWysZCQ1hHVWlgKvZkDtnjYSFfi3fdMYJVI9I=";
+    hash = "sha256-xWySGABNzbzr63JsEZOsTWqE/ozEMLRXKOIYCzYmmYs=";
   };
 
   postConfigure = ''
