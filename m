From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] unvanquished: drop unused lua input
Date: Mon, 05 Oct 2026 05:57:07 +0000
Message-ID: <570393.patch.384d3ff6ceee@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/384d3ff6ceee70325877ae4a2c6c4b750d6baae8
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unvanquished/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/un/unvanquished/package.nix b/pkgs/by-name/un/unvanquished/package.nix
index bf1133275743..ef48c14a251e 100644
--- a/pkgs/by-name/un/unvanquished/package.nix
+++ b/pkgs/by-name/un/unvanquished/package.nix
@@ -21,7 +21,6 @@
   libvorbis,
   libwebp,
   libx11,
-  lua5,
   makeDesktopItem,
   ncurses,
   nettle,
@@ -158,7 +157,6 @@ stdenv.mkDerivation rec {
     zlib
     ncurses
     geoip
-    lua5
     nettle
     curl
     sdl3
