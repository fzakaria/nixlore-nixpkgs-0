From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] snis-assets: add marcin-serwin to maintainers
Date: Sat, 26 Jul 2025 14:37:54 +0000
Message-ID: <428618.patch.61204f008203@nixpkgs.nixlore.dev>
In-Reply-To: <428618@nixpkgs.nixlore.dev>
References: <428618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428618/commits/61204f00820396365c1b3570b4b8d0f96dac5998
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/sn/snis-assets/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snis-assets/package.nix b/pkgs/by-name/sn/snis-assets/package.nix
index 72740cd99414..dc0ee2fe280e 100644
--- a/pkgs/by-name/sn/snis-assets/package.nix
+++ b/pkgs/by-name/sn/snis-assets/package.nix
@@ -41,7 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
       publicDomain
       free
     ];
-    maintainers = with lib.maintainers; [ pentane ];
+    maintainers = with lib.maintainers; [
+      pentane
+      marcin-serwin
+    ];
     platforms = lib.platforms.linux;
     hydraPlatforms = [ ];
   };
