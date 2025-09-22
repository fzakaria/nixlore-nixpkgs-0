From: "Elliot" <hack00mind@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lapce: remove myself as maintainer
Date: Mon, 22 Sep 2025 03:49:52 +0000
Message-ID: <445135.patch.3013d2d957bb@nixpkgs.nixlore.dev>
In-Reply-To: <445135@nixpkgs.nixlore.dev>
References: <445135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445135/commits/3013d2d957bb496421ab67e8e400ed6465fab659
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lapce/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/la/lapce/package.nix b/pkgs/by-name/la/lapce/package.nix
index 6ad86e3f36be..44880910a362 100644
--- a/pkgs/by-name/la/lapce/package.nix
+++ b/pkgs/by-name/la/lapce/package.nix
@@ -103,7 +103,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/lapce/lapce";
     changelog = "https://github.com/lapce/lapce/releases/tag/v${version}";
     license = with lib.licenses; [ asl20 ];
-    maintainers = with lib.maintainers; [ elliot ];
     mainProgram = "lapce";
   };
 }
