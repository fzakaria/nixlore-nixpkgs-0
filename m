From: "Prince527" <Prince527gaming@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] equicord: change all to unix
Date: Fri, 26 Sep 2025 21:44:51 +0000
Message-ID: <446454.patch.84475bd18469@nixpkgs.nixlore.dev>
In-Reply-To: <446454@nixpkgs.nixlore.dev>
References: <446454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446454/commits/84475bd184696d2d6e47f747036e3f5bedcc0735
X-GitHub-Login: Prince527GitHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/eq/equicord/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/eq/equicord/package.nix b/pkgs/by-name/eq/equicord/package.nix
index 2d4fc238f02d..646727334b6e 100644
--- a/pkgs/by-name/eq/equicord/package.nix
+++ b/pkgs/by-name/eq/equicord/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Other cutest Discord client mod";
     homepage = "https://github.com/Equicord/Equicord";
     license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.unix;
     maintainers = [
       lib.maintainers.NotAShelf
     ];
