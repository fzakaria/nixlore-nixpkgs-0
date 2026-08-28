From: "rokuroo" <mrakkakhairilazwar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update pkgs/by-name/ra/raind/package.nix
Date: Fri, 28 Aug 2026 07:10:16 +0000
Message-ID: <557274.patch.f9ab2cdb432c@nixpkgs.nixlore.dev>
In-Reply-To: <557274@nixpkgs.nixlore.dev>
References: <557274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557274/commits/f9ab2cdb432cfb27bd0ef14914d406104d86dee4
X-GitHub-Login: rokuroo171
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ross George <mrrosspgeorge@gmail.com>
---
 pkgs/by-name/ra/raind/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ra/raind/package.nix b/pkgs/by-name/ra/raind/package.nix
index 740dc1dcba2b..62a98af6b716 100644
--- a/pkgs/by-name/ra/raind/package.nix
+++ b/pkgs/by-name/ra/raind/package.nix
@@ -26,4 +26,4 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [ rokuroo171 ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
