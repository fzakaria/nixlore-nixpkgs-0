From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] fa_1: update moved src.url, make meta.homepage https
Date: Thu, 18 Dec 2025 04:57:05 +0000
Message-ID: <471884.patch.498a6ff4ebee@nixpkgs.nixlore.dev>
In-Reply-To: <471884@nixpkgs.nixlore.dev>
References: <471884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471884/commits/498a6ff4ebeee6abbe282f3103a308a9f209fb81
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fa_1/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fa_1/package.nix b/pkgs/by-name/fa/fa_1/package.nix
index 7d9d296dca24..433225f080c0 100644
--- a/pkgs/by-name/fa/fa_1/package.nix
+++ b/pkgs/by-name/fa/fa_1/package.nix
@@ -13,7 +13,7 @@ stdenvNoCC.mkDerivation {
   version = "${majorVersion}.${minorVersion}";
 
   src = fetchzip {
-    url = "https://dotcolon.net/download/fonts/fa_1_${majorVersion}${minorVersion}.zip";
+    url = "https://dotcolon.net/files/fonts/fa_1_${majorVersion}${minorVersion}.zip";
     hash = "sha256-BPJ+wZMYXY/yg5oEgBc5YnswA6A7w6V0gdv+cac0qdc=";
     stripRoot = false;
   };
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation {
   '';
 
   meta = {
-    homepage = "http://dotcolon.net/font/fa_1/";
+    homepage = "https://dotcolon.net/font/fa_1/";
     description = "Weighted decorative font";
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ minijackson ];
