From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] literata: fix description
Date: Mon, 18 Aug 2025 21:12:03 +0000
Message-ID: <434831.patch.c48bf3ff04c0@nixpkgs.nixlore.dev>
In-Reply-To: <434831@nixpkgs.nixlore.dev>
References: <434831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434831/commits/c48bf3ff04c024f4567567382eef975f82b1152f
X-GitHub-Login: xavwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/literata/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/literata/package.nix b/pkgs/by-name/li/literata/package.nix
index 30b06fa81592..260bef3f40eb 100644
--- a/pkgs/by-name/li/literata/package.nix
+++ b/pkgs/by-name/li/literata/package.nix
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    description = "A serif typeface designed for ebooks and optimized for reading";
+    description = "Serif typeface designed for ebooks and optimized for reading";
     homepage = "https://github.com/googlefonts/literata";
     license = lib.licenses.ofl;
     maintainers = with lib.maintainers; [ xavwe ];
