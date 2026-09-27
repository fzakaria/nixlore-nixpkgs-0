From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xdg-desktop-portal-wlr: adopt
Date: Sun, 27 Sep 2026 19:40:40 +0000
Message-ID: <567611.patch.4ba5383ea374@nixpkgs.nixlore.dev>
In-Reply-To: <567611@nixpkgs.nixlore.dev>
References: <567611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567611/commits/4ba5383ea3740cf1cbf4c12d29473d9ad1843a65
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix
index 1d53e7fe7910..86ca693021f6 100644
--- a/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix
+++ b/pkgs/by-name/xd/xdg-desktop-portal-wlr/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/emersion/xdg-desktop-portal-wlr";
     description = "xdg-desktop-portal backend for wlroots";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.quantenzitrone ];
     platforms = lib.platforms.linux;
     license = lib.licenses.mit;
   };
