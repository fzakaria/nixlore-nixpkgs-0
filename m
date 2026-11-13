From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] artalk: add missing files to frontend
Date: Fri, 13 Nov 2026 01:27:23 +0000
Message-ID: <587460.patch.f12ad3dea6e4@nixpkgs.nixlore.dev>
In-Reply-To: <587460@nixpkgs.nixlore.dev>
References: <587460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587460/commits/f12ad3dea6e467ac1efac4b5f8931e33e50c71b1
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artalk/frontend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/artalk/frontend.nix b/pkgs/by-name/ar/artalk/frontend.nix
index fa2c51e4bca9..dccbc75579b9 100644
--- a/pkgs/by-name/ar/artalk/frontend.nix
+++ b/pkgs/by-name/ar/artalk/frontend.nix
@@ -46,7 +46,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mkdir -p $out/{dist/{i18n,plugins},sidebar}
 
     # dist
-    cp ./ui/artalk/dist/{Artalk,ArtalkLite}.{css,js} $out/dist
+    cp ./ui/artalk/dist/{Artalk,ArtalkLite}.{css,iife.js,js} $out/dist
     cp ./ui/artalk/dist/i18n/*.js $out/dist/i18n
     cp ./ui/plugin-*/dist/*.js $out/dist/plugins
 
