From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switchaudio-osx: remove unnecessary xcodebuild dep
Date: Sun, 12 Apr 2026 05:18:32 +0000
Message-ID: <509180.patch.16e6736322c6@nixpkgs.nixlore.dev>
In-Reply-To: <509180@nixpkgs.nixlore.dev>
References: <509180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509180/commits/16e6736322c644f5b4c537eb9b8dcc57281abcc1
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/switchaudio-osx/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/sw/switchaudio-osx/package.nix b/pkgs/by-name/sw/switchaudio-osx/package.nix
index e359da554d7b..bc19ec897783 100644
--- a/pkgs/by-name/sw/switchaudio-osx/package.nix
+++ b/pkgs/by-name/sw/switchaudio-osx/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  xcodebuild,
   xcbuildHook,
 }:
 
@@ -17,8 +16,6 @@ stdenv.mkDerivation rec {
     hash = "sha256-AZJn5kHK/al94ONfIHcG+W0jyMfgdJkIngN+PVj+I44=";
   };
 
-  buildInputs = [ xcodebuild ];
-
   nativeBuildInputs = [ xcbuildHook ];
 
   patches = [
