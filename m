From: "Prince527" <Prince527gaming@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] equicord: darwin support
Date: Fri, 26 Sep 2025 21:44:50 +0000
Message-ID: <446454.patch.1057ba46cb15@nixpkgs.nixlore.dev>
In-Reply-To: <446454@nixpkgs.nixlore.dev>
References: <446454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446454/commits/1057ba46cb15479791f670c53af8a296b2a0ea7d
X-GitHub-Login: Prince527GitHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eq/equicord/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/eq/equicord/package.nix b/pkgs/by-name/eq/equicord/package.nix
index 4af0e0485e5d..2d4fc238f02d 100644
--- a/pkgs/by-name/eq/equicord/package.nix
+++ b/pkgs/by-name/eq/equicord/package.nix
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Other cutest Discord client mod";
     homepage = "https://github.com/Equicord/Equicord";
     license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.all;
     maintainers = [
       lib.maintainers.NotAShelf
     ];
