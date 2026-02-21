From: "Janez Podhostnik" <janez.podhostnik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] whosthere: switch supported platforms from linux -> unix
Date: Sat, 21 Feb 2026 12:54:42 +0000
Message-ID: <492762.patch.85abe706671c@nixpkgs.nixlore.dev>
In-Reply-To: <492762@nixpkgs.nixlore.dev>
References: <492762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492762/commits/85abe706671cdfbd9af4954633e8555f8b7b9467
X-GitHub-Login: janezpodhostnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whosthere/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whosthere/package.nix b/pkgs/by-name/wh/whosthere/package.nix
index e47c50f7af48..fac4be2372cc 100644
--- a/pkgs/by-name/wh/whosthere/package.nix
+++ b/pkgs/by-name/wh/whosthere/package.nix
@@ -55,7 +55,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/ramonvermeulen/whosthere";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ matthiasbeyer ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     mainProgram = "whosthere";
   };
 })
