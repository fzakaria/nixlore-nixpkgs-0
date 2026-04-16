From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mautrix-telegram: add bartoostveen to meta.maintainers
Date: Thu, 16 Apr 2026 17:37:57 +0000
Message-ID: <510662.patch.3d6c9c2cbaeb@nixpkgs.nixlore.dev>
In-Reply-To: <510662@nixpkgs.nixlore.dev>
References: <510662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510662/commits/3d6c9c2cbaeb257f29e46eb83a35050c81e5c4a8
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-telegram-go/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mautrix-telegram-go/package.nix b/pkgs/by-name/ma/mautrix-telegram-go/package.nix
index acf277dab09f..9a60851cc39b 100644
--- a/pkgs/by-name/ma/mautrix-telegram-go/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram-go/package.nix
@@ -41,6 +41,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.agpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
+      bartoostveen
       nyanloutre
       nickcao
     ];
