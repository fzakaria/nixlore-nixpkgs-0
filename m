From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] swiften: drop unused lua input
Date: Mon, 05 Oct 2026 05:57:05 +0000
Message-ID: <570393.patch.2e3e366dc463@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/2e3e366dc46325939076fa7531367dfce068250a
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiften/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sw/swiften/package.nix b/pkgs/by-name/sw/swiften/package.nix
index b3ccb17599ee..2bac847b7f2a 100644
--- a/pkgs/by-name/sw/swiften/package.nix
+++ b/pkgs/by-name/sw/swiften/package.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   libidn,
-  lua,
   miniupnpc,
   expat,
   zlib,
@@ -46,7 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libidn
-    lua
     miniupnpc
     expat
     zlib
