From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] ente-desktop: add maintainer iedame
Date: Tue, 16 Sep 2025 23:29:50 +0000
Message-ID: <443599.patch.b4724095f569@nixpkgs.nixlore.dev>
In-Reply-To: <443599@nixpkgs.nixlore.dev>
References: <443599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443599/commits/b4724095f569fcf5272e77611a10663fdb4a8118
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index 06e57581f319..9b971204ff7a 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -142,6 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       pinpox
       yuka
+      iedame
     ];
     platforms = lib.platforms.all;
   };
