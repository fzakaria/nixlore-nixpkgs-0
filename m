From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] tenderness: update moved src.url, make meta.homepage https
Date: Thu, 18 Dec 2025 04:56:58 +0000
Message-ID: <471884.patch.bae4f0d239cf@nixpkgs.nixlore.dev>
In-Reply-To: <471884@nixpkgs.nixlore.dev>
References: <471884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471884/commits/bae4f0d239cf937dd6acaffc1016183a27beca86
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tenderness/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tenderness/package.nix b/pkgs/by-name/te/tenderness/package.nix
index 9097a600c7b9..561459ae2a13 100644
--- a/pkgs/by-name/te/tenderness/package.nix
+++ b/pkgs/by-name/te/tenderness/package.nix
@@ -13,7 +13,7 @@ stdenvNoCC.mkDerivation {
   version = "${majorVersion}.${minorVersion}";
 
   src = fetchzip {
-    url = "https://dotcolon.net/download/fonts/tenderness_${majorVersion}${minorVersion}.zip";
+    url = "https://dotcolon.net/files/fonts/tenderness_${majorVersion}${minorVersion}.zip";
     hash = "sha256-bwJKW+rY7/r2pBCSA6HYlaRMsI/U8UdW2vV4tmYuJww=";
     stripRoot = false;
   };
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = {
-    homepage = "http://dotcolon.net/font/tenderness/";
+    homepage = "https://dotcolon.net/font/tenderness/";
     description = "Serif font designed by Sora Sagano with old-style figures";
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
