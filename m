From: "wrench-exile-legacy" <user@wrench-exile-legacy.site>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] papermc: add wrench-exile-legacy to maintainers
Date: Thu, 17 Sep 2026 17:32:16 +0000
Message-ID: <564295.patch.a4bd82cc9966@nixpkgs.nixlore.dev>
In-Reply-To: <564295@nixpkgs.nixlore.dev>
References: <564295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564295/commits/a4bd82cc99663b9f71b6ca55f9227ea42c19e83d
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/papermc/derivation.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/papermc/derivation.nix b/pkgs/games/papermc/derivation.nix
index 7e4ffa6eebe8..78c46d0207f7 100644
--- a/pkgs/games/papermc/derivation.nix
+++ b/pkgs/games/papermc/derivation.nix
@@ -54,6 +54,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       aaronjanse
       MayNiklas
+      wrench-exile-legacy
     ];
     mainProgram = "minecraft-server";
   };
