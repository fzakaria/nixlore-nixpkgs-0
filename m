From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] terraria-server: remove ncfavier as maintainer
Date: Mon, 02 Feb 2026 23:42:59 +0000
Message-ID: <486423.patch.1c6fa20a9e58@nixpkgs.nixlore.dev>
In-Reply-To: <486423@nixpkgs.nixlore.dev>
References: <486423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486423/commits/1c6fa20a9e58303b1dfa7bd6c567fcf5898cf486
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terraria-server/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/te/terraria-server/package.nix b/pkgs/by-name/te/terraria-server/package.nix
index 5129241700cd..361bc2063956 100644
--- a/pkgs/by-name/te/terraria-server/package.nix
+++ b/pkgs/by-name/te/terraria-server/package.nix
@@ -45,7 +45,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.unfree;
     mainProgram = "TerrariaServer";
     maintainers = with lib.maintainers; [
-      ncfavier
       tomasajt
     ];
   };
