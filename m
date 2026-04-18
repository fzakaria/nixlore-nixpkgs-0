From: "kira" <67888720+koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rofi-games: add koffydrop as maintainer
Date: Sat, 18 Apr 2026 16:49:42 +0000
Message-ID: <511185.patch.05a9c296d284@nixpkgs.nixlore.dev>
In-Reply-To: <511185@nixpkgs.nixlore.dev>
References: <511185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511185/commits/05a9c296d284e30717ce7d027673b0cb1c58abbc
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rofi-games/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/rofi-games/package.nix b/pkgs/by-name/ro/rofi-games/package.nix
index 8878f6661f1f..714ffa1b23a0 100644
--- a/pkgs/by-name/ro/rofi-games/package.nix
+++ b/pkgs/by-name/ro/rofi-games/package.nix
@@ -61,7 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Rofi plugin which adds a mode that will list available games for launch along with their box art";
     homepage = "https://github.com/Rolv-Apneseth/rofi-games";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ tomasajt ];
+    maintainers = with lib.maintainers; [
+      tomasajt
+      koffydrop
+    ];
     platforms = lib.platforms.linux;
   };
 })
