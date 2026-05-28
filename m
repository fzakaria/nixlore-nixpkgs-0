From: "gusahlg" <gusahlg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gharial: fix formatting
Date: Thu, 28 May 2026 18:15:52 +0000
Message-ID: <525306.patch.bc5d031c3520@nixpkgs.nixlore.dev>
In-Reply-To: <525306@nixpkgs.nixlore.dev>
References: <525306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525306/commits/bc5d031c352003adc955ba05d0f41aac8d091d2d
X-GitHub-Login: gusahlg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gharial/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gh/gharial/package.nix b/pkgs/by-name/gh/gharial/package.nix
index c9d736e79769..c5a5acc347c0 100644
--- a/pkgs/by-name/gh/gharial/package.nix
+++ b/pkgs/by-name/gh/gharial/package.nix
@@ -1,9 +1,9 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, wayland
-,
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  wayland,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "gharial";
@@ -35,4 +35,3 @@ rustPlatform.buildRustPackage rec {
     platforms = lib.platforms.linux;
   };
 }
-
