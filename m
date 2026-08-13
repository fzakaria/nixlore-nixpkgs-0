From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] SDL_audiolib: fmt -> fmt_11, unbreak
Date: Thu, 13 Aug 2026 18:42:49 +0000
Message-ID: <552375.patch.6d745118d98c@nixpkgs.nixlore.dev>
In-Reply-To: <552375@nixpkgs.nixlore.dev>
References: <552375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552375/commits/6d745118d98cc2659f6cab2ff239a4aec74f3462
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/341553959
---
 pkgs/by-name/sd/SDL_audiolib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_audiolib/package.nix b/pkgs/by-name/sd/SDL_audiolib/package.nix
index 22f782e32fc9..173b7156d323 100644
--- a/pkgs/by-name/sd/SDL_audiolib/package.nix
+++ b/pkgs/by-name/sd/SDL_audiolib/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   stdenv,
   flac,
-  fmt,
+  fmt_11,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     SDL2
     flac
-    fmt
+    fmt_11
   ];
 
   strictDeps = true;
