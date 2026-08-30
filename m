From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libvgm: Drop OPNA2608 from meta.maintainers
Date: Sun, 30 Aug 2026 02:09:24 +0000
Message-ID: <557880.patch.d9b724e7c252@nixpkgs.nixlore.dev>
In-Reply-To: <557880@nixpkgs.nixlore.dev>
References: <557880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557880/commits/d9b724e7c2524886c536786877e0bfa97c1e8b4c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slopped up since at least 2026-01-12.

Thanks for not telling me sooner GitHub... :(
---
 pkgs/by-name/li/libvgm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libvgm/package.nix b/pkgs/by-name/li/libvgm/package.nix
index 1ccf7b2402b3..9501dc43dc98 100644
--- a/pkgs/by-name/li/libvgm/package.nix
+++ b/pkgs/by-name/li/libvgm/package.nix
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.licenses.unfree # https://github.com/ValleyBell/libvgm/issues/43
       else
         lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     pkgConfigModules = [
       "vgm-utils"
