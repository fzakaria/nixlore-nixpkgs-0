From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] nacelle: update moved src.url, make meta.homepage https
Date: Thu, 18 Dec 2025 04:57:02 +0000
Message-ID: <471884.patch.d8a1518f51f2@nixpkgs.nixlore.dev>
In-Reply-To: <471884@nixpkgs.nixlore.dev>
References: <471884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471884/commits/d8a1518f51f26a85ec84155812069310efd2f6ab
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nacelle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nacelle/package.nix b/pkgs/by-name/na/nacelle/package.nix
index d78c167cd40f..7d9e434c5898 100644
--- a/pkgs/by-name/na/nacelle/package.nix
+++ b/pkgs/by-name/na/nacelle/package.nix
@@ -13,7 +13,7 @@ stdenvNoCC.mkDerivation {
   version = "${majorVersion}.${minorVersion}";
 
   src = fetchzip {
-    url = "https://dotcolon.net/download/fonts/nacelle_${majorVersion}${minorVersion}.zip";
+    url = "https://dotcolon.net/files/fonts/nacelle_${majorVersion}${minorVersion}.zip";
     hash = "sha256-e4QsPiyfWEAYHWdwR3CkGc2UzuA3hZPYYlWtIubY0Oo=";
     stripRoot = false;
   };
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = {
-    homepage = "http://dotcolon.net/font/nacelle/";
+    homepage = "https://dotcolon.net/font/nacelle/";
     description = "Improved version of the Aileron font";
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ minijackson ];
