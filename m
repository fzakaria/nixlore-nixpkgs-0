From: "jtliang24" <jtliang24@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] artix-games-launcher: fix meta to align with pname
Date: Wed, 03 Dec 2025 05:08:11 +0000
Message-ID: <467376.patch.38c9f3917710@nixpkgs.nixlore.dev>
In-Reply-To: <467376@nixpkgs.nixlore.dev>
References: <467376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467376/commits/38c9f39177105db60468195a830aea87f01d45e3
X-GitHub-Login: jtliang24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artix-games-launcher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/artix-games-launcher/package.nix b/pkgs/by-name/ar/artix-games-launcher/package.nix
index 9ee50a47a602..08469ca6f0a4 100644
--- a/pkgs/by-name/ar/artix-games-launcher/package.nix
+++ b/pkgs/by-name/ar/artix-games-launcher/package.nix
@@ -29,7 +29,7 @@ appimageTools.wrapType2 {
     description = "Launcher for games by Artix Entertainment";
     homepage = "https://www.artix.com/downloads/artixlauncher";
     license = lib.licenses.unfree;
-    mainProgram = "artix-game-launcher";
+    mainProgram = "artix-games-launcher";
     maintainers = with lib.maintainers; [ jtliang24 ];
     platforms = [ "x86_64-linux" ];
   };
