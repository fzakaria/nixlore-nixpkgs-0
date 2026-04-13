From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] polyml: replace kovirobi with sempiternal-aurora as maintainer
Date: Mon, 13 Apr 2026 12:26:26 +0000
Message-ID: <509550.patch.d9bf2ea7eaef@nixpkgs.nixlore.dev>
In-Reply-To: <509550@nixpkgs.nixlore.dev>
References: <509550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509550/commits/d9bf2ea7eaef208ce218755d80d014c5d38a858b
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
