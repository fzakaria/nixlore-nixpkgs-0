From: "fe2-Nyxar" <nyxar49@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nocturne: add Darwin support
Date: Sat, 13 Jun 2026 22:01:22 +0000
Message-ID: <531486.patch.aab0e5cc8025@nixpkgs.nixlore.dev>
In-Reply-To: <531486@nixpkgs.nixlore.dev>
References: <531486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531486/commits/aab0e5cc8025ed2c346e33d3312cfec4c91bd558
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nocturne/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/nocturne/package.nix b/pkgs/by-name/no/nocturne/package.nix
index 947eebf43c80..0a24c47b00fc 100644
--- a/pkgs/by-name/no/nocturne/package.nix
+++ b/pkgs/by-name/no/nocturne/package.nix
@@ -26,7 +26,6 @@
   libavif,
   libheif,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "nocturne";
   version = "1.2.2";
@@ -111,6 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ pbsds ];
     mainProgram = "nocturne";
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
