From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] desmume: drop unused lua input
Date: Mon, 05 Oct 2026 05:56:57 +0000
Message-ID: <570393.patch.30d22f3dee67@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/30d22f3dee678462bc98ed389313e662608c1344
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/desmume/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/de/desmume/package.nix b/pkgs/by-name/de/desmume/package.nix
index 11292e32d42f..cfd9d34745e3 100644
--- a/pkgs/by-name/de/desmume/package.nix
+++ b/pkgs/by-name/de/desmume/package.nix
@@ -14,7 +14,6 @@
   libxmu,
   libpcap,
   libtool,
-  lua,
   meson,
   ninja,
   openal,
@@ -54,7 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     desktop-file-utils
     intltool
     libtool
-    lua
     meson
     ninja
     pkg-config
