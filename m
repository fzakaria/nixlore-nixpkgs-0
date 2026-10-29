From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] atari800: add meta.changelog
Date: Thu, 29 Oct 2026 20:27:07 +0000
Message-ID: <580664.patch.1b02f9cafca6@nixpkgs.nixlore.dev>
In-Reply-To: <580664@nixpkgs.nixlore.dev>
References: <580664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580664/commits/1b02f9cafca68fff777c5de559fd1080ca127cc5
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atari800/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/at/atari800/package.nix b/pkgs/by-name/at/atari800/package.nix
index 5c3d34450cbe..6fbb1eab3d88 100644
--- a/pkgs/by-name/at/atari800/package.nix
+++ b/pkgs/by-name/at/atari800/package.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://atari800.github.io/";
+    changelog = "https://github.com/atari800/atari800/releases/tag/${finalAttrs.src.rev}";
     description = "Atari 8-bit emulator";
     longDescription = ''
       Atari800 is the emulator of Atari 8-bit computer systems and 5200 game
