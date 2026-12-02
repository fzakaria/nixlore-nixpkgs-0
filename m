From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fallout2-ce: add iedame to maintainers
Date: Wed, 02 Dec 2026 06:20:17 +0000
Message-ID: <596445.patch.7df8da2e3bfc@nixpkgs.nixlore.dev>
In-Reply-To: <596445@nixpkgs.nixlore.dev>
References: <596445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596445/commits/7df8da2e3bfc8e74367c1373a44f78782627a889
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fa/fallout2-ce/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fa/fallout2-ce/package.nix b/pkgs/by-name/fa/fallout2-ce/package.nix
index 2e1858af0965..0fae230f1ede 100644
--- a/pkgs/by-name/fa/fallout2-ce/package.nix
+++ b/pkgs/by-name/fa/fallout2-ce/package.nix
@@ -126,7 +126,10 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/alexbatalov/fallout2-ce";
     license = lib.licenses.sustainableUse;
-    maintainers = with lib.maintainers; [ hughobrien ];
+    maintainers = with lib.maintainers; [
+      hughobrien
+      iedame
+    ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "fallout2-ce";
   };
