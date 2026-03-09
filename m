From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] uplosi: add charludo to maintainers
Date: Mon, 09 Mar 2026 14:42:04 +0000
Message-ID: <498247.patch.03645b24905b@nixpkgs.nixlore.dev>
In-Reply-To: <498247@nixpkgs.nixlore.dev>
References: <498247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498247/commits/03645b24905ba11ffdefba44eabf98be0d15b866
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/uplosi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/up/uplosi/package.nix b/pkgs/by-name/up/uplosi/package.nix
index daa4743654e2..9e8bf5ae129b 100644
--- a/pkgs/by-name/up/uplosi/package.nix
+++ b/pkgs/by-name/up/uplosi/package.nix
@@ -46,6 +46,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       katexochen
       malt3
+      charludo
     ];
     platforms = lib.platforms.unix;
   };
