From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] xteddy: fix homepage
Date: Fri, 25 Sep 2026 22:33:50 +0000
Message-ID: <566989.patch.6eb789e148df@nixpkgs.nixlore.dev>
In-Reply-To: <566989@nixpkgs.nixlore.dev>
References: <566989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566989/commits/6eb789e148dfb5af2072391ebbc23b5232e57a37
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xteddy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xt/xteddy/package.nix b/pkgs/by-name/xt/xteddy/package.nix
index 07561e7e5cdb..8b63869dea91 100644
--- a/pkgs/by-name/xt/xteddy/package.nix
+++ b/pkgs/by-name/xt/xteddy/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Cuddly teddy bear for your X desktop";
-    homepage = "https://weber.itn.liu.se/~stegu/xteddy/";
+    homepage = "https://salsa.debian.org/games-team/xteddy";
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.xaverdh ];
     platforms = lib.platforms.linux;
