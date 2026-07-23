From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] sayonara: remove unused pcre dependency
Date: Thu, 23 Jul 2026 15:44:33 +0000
Message-ID: <544903.patch.fcaafec568c2@nixpkgs.nixlore.dev>
In-Reply-To: <544903@nixpkgs.nixlore.dev>
References: <544903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544903/commits/fcaafec568c269f7cf9596fec306482b1eb9e591
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #356387
closes #532653

Validated using diffoscope, package output is identical with and without pcre apart from nix store path.
---
 pkgs/by-name/sa/sayonara/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sa/sayonara/package.nix b/pkgs/by-name/sa/sayonara/package.nix
index 4a34c298a366..9fbc38ebfab4 100644
--- a/pkgs/by-name/sa/sayonara/package.nix
+++ b/pkgs/by-name/sa/sayonara/package.nix
@@ -7,7 +7,6 @@
   lib,
   libpulseaudio,
   ninja,
-  pcre,
   pkg-config,
   taglib,
   zlib,
@@ -43,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libpulseaudio
-    pcre
     libsForQt5.qtbase
     taglib
     zlib
