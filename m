From: "Arne Keller" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gams: limit platforms to actually supported
Date: Wed, 09 Dec 2026 22:18:32 +0000
Message-ID: <600053.patch.72d898889b61@nixpkgs.nixlore.dev>
In-Reply-To: <600053@nixpkgs.nixlore.dev>
References: <600053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600053/commits/72d898889b61b11493d0509f645adb05bfe329d5
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gams/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gams/package.nix b/pkgs/by-name/ga/gams/package.nix
index 640fe480e871..88e6ab58f2bf 100644
--- a/pkgs/by-name/ga/gams/package.nix
+++ b/pkgs/by-name/ga/gams/package.nix
@@ -62,6 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     maintainers = [ lib.maintainers.Scriptkiddi ];
-    platforms = lib.platforms.linux;
+    platforms = [ "x86_64-linux" ];
   };
 })
