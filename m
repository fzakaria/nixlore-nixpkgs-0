From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mautrix-telegram: add bartoostveen to meta.maintainers
Date: Wed, 03 Jun 2026 15:12:28 +0000
Message-ID: <527617.patch.7e1759384543@nixpkgs.nixlore.dev>
In-Reply-To: <527617@nixpkgs.nixlore.dev>
References: <527617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527617/commits/7e1759384543dbcca6a641dec00929b5aadbcc8c
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-telegram/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
index 9996cf8ca674..060673a08eff 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -37,6 +37,7 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.agpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
+      bartoostveen
       nyanloutre
       nickcao
     ];
