From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xautoclick: remove pcre
Date: Fri, 29 May 2026 21:55:45 +0000
Message-ID: <525729.patch.f4a52323a16f@nixpkgs.nixlore.dev>
In-Reply-To: <525729@nixpkgs.nixlore.dev>
References: <525729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525729/commits/f4a52323a16f2b688c0ec00c8c4e929055cd4f97
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xautoclick/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/xa/xautoclick/package.nix b/pkgs/by-name/xa/xautoclick/package.nix
index feabaffefe8f..81e9e07d708a 100644
--- a/pkgs/by-name/xa/xautoclick/package.nix
+++ b/pkgs/by-name/xa/xautoclick/package.nix
@@ -9,7 +9,6 @@
   libevdev,
   gtkSupport ? true,
   gtk3,
-  pcre,
   glib,
   wrapGAppsHook3,
   fltkSupport ? true,
@@ -47,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals gtkSupport [
     gtk3
-    pcre
     glib
     wrapGAppsHook3
   ]
