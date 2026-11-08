From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rush-parallel: add kamadorueda to maintainers
Date: Sun, 08 Nov 2026 08:56:45 +0000
Message-ID: <584871.patch.746614edf24e@nixpkgs.nixlore.dev>
In-Reply-To: <584871@nixpkgs.nixlore.dev>
References: <584871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584871/commits/746614edf24edd43caab0f5d55e6441f49a188ba
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/ru/rush-parallel/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rush-parallel/package.nix b/pkgs/by-name/ru/rush-parallel/package.nix
index 966a932948bf..94a7c02a622d 100644
--- a/pkgs/by-name/ru/rush-parallel/package.nix
+++ b/pkgs/by-name/ru/rush-parallel/package.nix
@@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/shenwei356/rush";
     changelog = "https://github.com/shenwei356/rush/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
     mainProgram = "rush";
   };
 })
