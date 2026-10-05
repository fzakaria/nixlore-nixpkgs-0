From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] skyemu: drop unused lua input
Date: Mon, 05 Oct 2026 05:56:54 +0000
Message-ID: <570393.patch.313e739ee945@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/313e739ee945c4a4a795fbadf77ada042fd758eb
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skyemu/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sk/skyemu/package.nix b/pkgs/by-name/sk/skyemu/package.nix
index e4d13f1a453b..4d8f08daa463 100644
--- a/pkgs/by-name/sk/skyemu/package.nix
+++ b/pkgs/by-name/sk/skyemu/package.nix
@@ -14,7 +14,6 @@
   libx11,
   libxi,
   libxcursor,
-  lua,
   makeDesktopItem,
   copyDesktopItems,
 }:
@@ -49,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxi
     libxcursor
-    lua
   ];
 
   cmakeFlags = [
