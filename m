From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] seshat: update moved src.url, make meta.homepage https
Date: Thu, 18 Dec 2025 04:56:59 +0000
Message-ID: <471884.patch.4c775f3200ac@nixpkgs.nixlore.dev>
In-Reply-To: <471884@nixpkgs.nixlore.dev>
References: <471884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471884/commits/4c775f3200ac9237a9eed7db954f18c389b9afb2
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seshat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/seshat/package.nix b/pkgs/by-name/se/seshat/package.nix
index 35bdda26f313..681773a54d7c 100644
--- a/pkgs/by-name/se/seshat/package.nix
+++ b/pkgs/by-name/se/seshat/package.nix
@@ -13,7 +13,7 @@ stdenvNoCC.mkDerivation {
   version = "${majorVersion}.${minorVersion}";
 
   src = fetchzip {
-    url = "https://dotcolon.net/download/fonts/seshat_${majorVersion}${minorVersion}.zip";
+    url = "https://dotcolon.net/files/fonts/seshat_${majorVersion}${minorVersion}.zip";
     hash = "sha256-XgprDhzAbcTzZw2QOwpCnzusYheYmSlM+ApU+Y0wO2Q=";
     stripRoot = false;
   };
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = {
-    homepage = "http://dotcolon.net/font/seshat/";
+    homepage = "https://dotcolon.net/font/seshat/";
     description = "Roman body font designed for main text by Sora Sagano";
     longDescription = ''
       Seshat is a Roman body font designed for the main text. By
