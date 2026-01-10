From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] xorg.editres: remove from xorg scope
Date: Sat, 10 Jan 2026 11:10:19 +0000
Message-ID: <478700.patch.1eee2ead1a6e@nixpkgs.nixlore.dev>
In-Reply-To: <478700@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700/commits/1eee2ead1a6e5dceba4b135639f2d116d4a32f7e
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/default.nix   | 2 --
 pkgs/servers/x11/xorg/overrides.nix | 1 +
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 973e3a3a7103..b7faf27f8604 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -1,7 +1,6 @@
 # THIS IS A GENERATED FILE.  DO NOT EDIT!
 {
   lib,
-  editres,
   font-adobe-100dpi,
   font-adobe-75dpi,
   font-adobe-utopia-100dpi,
@@ -211,7 +210,6 @@
 self: with self; {
 
   inherit
-    editres
     fonttosfnt
     gccmakedep
     iceauth
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 5b3b48632866..b72339984072 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -106,6 +106,7 @@ self: super:
   appres = lib.warnOnInstantiate "appres has been removed from xorg namespace, use pkgs.appres instead" pkgs.appres; # added 2026-01-10
   bdftopcf = lib.warnOnInstantiate "bdftopcf has been removed from xorg namespace, use pkgs.bdftopcf instead" pkgs.bdftopcf; # added 2026-01-10
   bitmap = lib.warnOnInstantiate "bitmap has been removed from xorg namespace, use pkgs.bitmap instead" pkgs.bitmap; # added 2026-01-10
+  editres = lib.warnOnInstantiate "editres has been removed from xorg namespace, use pkgs.editres instead" pkgs.editres; # added 2026-01-10
   fontbitstreamspeedo = throw "Bitstream Speedo is an obsolete font format that hasn't been supported by Xorg since 2005"; # added 2025-09-24
   libXtrap = throw "XTrap was a proposed X11 extension that hasn't been in Xorg since X11R6 in 1994, it is deprecated and archived upstream."; # added 2025-12-13
   xf86videoglide = throw "The Xorg Glide video driver has been archived upstream due to being obsolete"; # added 2025-12-13
