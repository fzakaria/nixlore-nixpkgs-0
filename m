From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] kdePackages.glaxnimate: add darwin support
Date: Sat, 08 Aug 2026 20:22:34 +0000
Message-ID: <550592.patch.c178611d086b@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592/commits/c178611d086b4766cb6eec1f7b5a8349f084fff8
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/glaxnimate/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/kde/misc/glaxnimate/default.nix b/pkgs/kde/misc/glaxnimate/default.nix
index 130589b0f34f..e6d322f0b806 100644
--- a/pkgs/kde/misc/glaxnimate/default.nix
+++ b/pkgs/kde/misc/glaxnimate/default.nix
@@ -59,5 +59,6 @@ mkKdeDerivation rec {
     ];
     maintainers = [ lib.maintainers.tobiasBora ];
     mainProgram = "glaxnimate";
+    platforms = lib.platforms.unix;
   };
 }
