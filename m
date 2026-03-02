From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] roborev: fix treefmt lint
Date: Mon, 02 Mar 2026 15:36:05 +0000
Message-ID: <495870.patch.510713b2743c@nixpkgs.nixlore.dev>
In-Reply-To: <495870@nixpkgs.nixlore.dev>
References: <495870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495870/commits/510713b2743c60be6c93951323aa5f537aef6c95
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made-with: Cursor
---
 pkgs/by-name/ro/roborev/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/roborev/package.nix b/pkgs/by-name/ro/roborev/package.nix
index bf455a7459da..813b97febb6e 100644
--- a/pkgs/by-name/ro/roborev/package.nix
+++ b/pkgs/by-name/ro/roborev/package.nix
@@ -51,7 +51,7 @@ buildGoModule (finalAttrs: {
     description = "Continuous background code review for coding agents";
     homepage = "https://github.com/roborev-dev/roborev";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ];
+    maintainers = [ ];
     mainProgram = "roborev";
   };
 })
