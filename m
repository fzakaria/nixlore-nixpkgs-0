From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fcitx5-areca: update meta.description
Date: Fri, 21 Aug 2026 11:42:10 +0000
Message-ID: <555032.patch.215e0e5b7a66@nixpkgs.nixlore.dev>
In-Reply-To: <555032@nixpkgs.nixlore.dev>
References: <555032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555032/commits/215e0e5b7a66f3ce8feab7fcb56c4a7aded0debc
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-areca/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcitx5-areca/package.nix b/pkgs/by-name/fc/fcitx5-areca/package.nix
index 7d1b4113157d..d1d98d0eb590 100644
--- a/pkgs/by-name/fc/fcitx5-areca/package.nix
+++ b/pkgs/by-name/fc/fcitx5-areca/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "A Vietnamese input method addon for Fcitx5";
+    description = "Vietnamese input method addon for Fcitx5";
     homepage = "https://github.com/xhkzeroone/ArecaIME";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ justanoobcoder ];
