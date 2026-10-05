From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] animeko: drop unused lua input
Date: Mon, 05 Oct 2026 05:56:55 +0000
Message-ID: <570393.patch.0eadc72feb10@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/0eadc72feb10494bd608c2094910be22e492888e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/animeko/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index 5dd297d61972..91471ef1da1a 100644
--- a/pkgs/by-name/an/animeko/package.nix
+++ b/pkgs/by-name/an/animeko/package.nix
@@ -53,7 +53,6 @@
   libmpeg2,
   libxcb-keysyms,
   lirc,
-  lua5_2,
   taglib,
   libspatialaudio,
   libmtp,
@@ -205,7 +204,6 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg_6
     libxcb-keysyms
     lirc
-    lua5_2
     taglib
     libspatialaudio
     speexdsp
