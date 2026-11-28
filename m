From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shattered-pixel-dungeon: add iedame to maintainers
Date: Sat, 28 Nov 2026 22:40:02 +0000
Message-ID: <594760.patch.9f6218fdf052@nixpkgs.nixlore.dev>
In-Reply-To: <594760@nixpkgs.nixlore.dev>
References: <594760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594760/commits/9f6218fdf0527c697e7a3a14c07d077d41e6b1dc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix b/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
index 507ff5624779..346ae5157984 100644
--- a/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
+++ b/pkgs/by-name/sh/shattered-pixel-dungeon/generic.nix
@@ -139,7 +139,10 @@ stdenv.mkDerivation (
           binaryBytecode # deps
         ];
         license = lib.licenses.gpl3Plus;
-        maintainers = with lib.maintainers; [ fgaz ];
+        maintainers = with lib.maintainers; [
+          fgaz
+          iedame
+        ];
         platforms = lib.platforms.all;
         mainProgram = pname;
       }
