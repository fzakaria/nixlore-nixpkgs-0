From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xautoclick: remove pcre
Date: Fri, 29 May 2026 22:28:17 +0000
Message-ID: <525749.patch.b138336becd3@nixpkgs.nixlore.dev>
In-Reply-To: <525749@nixpkgs.nixlore.dev>
References: <525749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525749/commits/b138336becd3cfc357cc08d8329c22896b1e9e2f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f4a52323a16f2b688c0ec00c8c4e929055cd4f97)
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
