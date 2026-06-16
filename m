From: =?utf-8?q?Luukas_P=C3=B6rtfors?= <lajp@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitsas: add lajp as maintainer
Date: Tue, 16 Jun 2026 06:02:22 +0000
Message-ID: <532197.patch.b9d700b75932@nixpkgs.nixlore.dev>
In-Reply-To: <532197@nixpkgs.nixlore.dev>
References: <532197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532197/commits/b9d700b759322d739576540a1d6575d7a2c97f9d
X-GitHub-Login: lajp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kitsas/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kitsas/package.nix b/pkgs/by-name/ki/kitsas/package.nix
index d96b64028c4d..d54b1f68ad55 100644
--- a/pkgs/by-name/ki/kitsas/package.nix
+++ b/pkgs/by-name/ki/kitsas/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/artoh/kitupiikki";
     license = lib.licenses.gpl3Plus;
     mainProgram = "kitsas";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.lajp ];
     platforms = lib.platforms.unix;
   };
 })
