From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] vegur: make meta.homepage https
Date: Thu, 18 Dec 2025 04:56:57 +0000
Message-ID: <471884.patch.cacdaf38a00e@nixpkgs.nixlore.dev>
In-Reply-To: <471884@nixpkgs.nixlore.dev>
References: <471884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471884/commits/cacdaf38a00ed8a5a90ad9caf6bfbf19be7d69e8
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vegur/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vegur/package.nix b/pkgs/by-name/ve/vegur/package.nix
index 0d801ebdd3b7..caddd6e69efc 100644
--- a/pkgs/by-name/ve/vegur/package.nix
+++ b/pkgs/by-name/ve/vegur/package.nix
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "http://dotcolon.net/fonts/vegur/";
+    homepage = "https://dotcolon.net/fonts/vegur/";
     description = "Humanist sans serif font";
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
