From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] eumonia: update moved src.url, make meta.homepage https
Date: Thu, 18 Dec 2025 04:57:08 +0000
Message-ID: <471884.patch.ab7febf57719@nixpkgs.nixlore.dev>
In-Reply-To: <471884@nixpkgs.nixlore.dev>
References: <471884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471884/commits/ab7febf577195de9a92ef7a1e10cf25dd686d5d1
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/eunomia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/eu/eunomia/package.nix b/pkgs/by-name/eu/eunomia/package.nix
index 3d4bb14a26f1..bc76fa9800f7 100644
--- a/pkgs/by-name/eu/eunomia/package.nix
+++ b/pkgs/by-name/eu/eunomia/package.nix
@@ -13,7 +13,7 @@ stdenvNoCC.mkDerivation {
   version = "${majorVersion}.${minorVersion}";
 
   src = fetchzip {
-    url = "https://dotcolon.net/download/fonts/eunomia_${majorVersion}${minorVersion}.zip";
+    url = "https://dotcolon.net/files/fonts/eunomia_${majorVersion}${minorVersion}.zip";
     hash = "sha256-Rd2EakaTWjzoEV00tHTgg/bXgJUFfPjCyQUWi7QhFG4=";
     stripRoot = false;
   };
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = {
-    homepage = "http://dotcolon.net/font/eunomia/";
+    homepage = "https://dotcolon.net/font/eunomia/";
     description = "Futuristic decorative font";
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
