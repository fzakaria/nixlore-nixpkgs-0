From: "gegnep" <96670443+gegnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gale: add gegnep to maintainers
Date: Mon, 09 Nov 2026 03:43:11 +0000
Message-ID: <585251.patch.1736b047ba35@nixpkgs.nixlore.dev>
In-Reply-To: <585251@nixpkgs.nixlore.dev>
References: <585251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585251/commits/1736b047ba359427dfc5b35d1918a5f0c95a857f
X-GitHub-Login: gegnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gale/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index f72065faefae..c79f6a3fb01a 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -108,6 +108,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       tomasajt
       notohh
+      gegnep
     ];
     platforms = lib.platforms.linux;
   };
