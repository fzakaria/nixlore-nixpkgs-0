From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] polyml: replace kovirobi with sempiternal-aurora as maintainer
Date: Thu, 04 Jun 2026 14:30:56 +0000
Message-ID: <527988.patch.19e44e2608e8@nixpkgs.nixlore.dev>
In-Reply-To: <527988@nixpkgs.nixlore.dev>
References: <527988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527988/commits/19e44e2608e842745dde447a432609c8b3d30147
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d9bf2ea7eaef208ce218755d80d014c5d38a858b)
---
 pkgs/by-name/po/polyml/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polyml/package.nix b/pkgs/by-name/po/polyml/package.nix
index 2e0b750e8c1a..d8f6aff45d7f 100644
--- a/pkgs/by-name/po/polyml/package.nix
+++ b/pkgs/by-name/po/polyml/package.nix
@@ -58,8 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     # Broken as make target `polyimport.o` requires running code
     # compiled by the cross-compiler
     broken = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
-    maintainers = with lib.maintainers; [
-      kovirobi
-    ];
+    maintainers = with lib.maintainers; [ sempiternal-aurora ];
   };
 })
