From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alfis: gui variant is fixed now
Date: Mon, 27 Oct 2025 23:40:36 +0000
Message-ID: <456323.patch.ce515224a413@nixpkgs.nixlore.dev>
In-Reply-To: <456323@nixpkgs.nixlore.dev>
References: <456323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456323/commits/ce515224a41375fb6e3d8955a1585f0c1b53e4ed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alfis/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/al/alfis/package.nix b/pkgs/by-name/al/alfis/package.nix
index 0fedc77cc4f7..67ff87511302 100644
--- a/pkgs/by-name/al/alfis/package.nix
+++ b/pkgs/by-name/al/alfis/package.nix
@@ -52,8 +52,5 @@ rustPlatform.buildRustPackage rec {
     maintainers = with lib.maintainers; [ misuzu ];
     platforms = lib.platforms.unix;
     mainProgram = "alfis";
-    # needs libsoup-2.4, which is soon going to be removed
-    # https://github.com/NixOS/nixpkgs/pull/450065
-    broken = withGui;
   };
 }
