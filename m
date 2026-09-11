From: "sotormd" <sotormd@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sway: add sotormd as maintainer
Date: Fri, 11 Sep 2026 03:20:07 +0000
Message-ID: <562108.patch.7850cc617163@nixpkgs.nixlore.dev>
In-Reply-To: <562108@nixpkgs.nixlore.dev>
References: <562108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562108/commits/7850cc61716346a490c30b7446ad23fec1a59c3c
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sway-unwrapped/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
index 3a83dac0c015..6764aa45dbdd 100644
--- a/pkgs/by-name/sw/sway-unwrapped/package.nix
+++ b/pkgs/by-name/sw/sway-unwrapped/package.nix
@@ -139,7 +139,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/swaywm/sway/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux ++ lib.platforms.freebsd;
-    maintainers = with lib.maintainers; [ c6rg0 ];
+    maintainers = with lib.maintainers; [
+      c6rg0
+      sotormd
+    ];
     mainProgram = "sway";
   };
 })
