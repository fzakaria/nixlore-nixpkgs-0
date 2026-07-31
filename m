From: "Mershl" <mweires@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] yaru-theme: revert removal and remove gtk-engine-murrine dep
Date: Fri, 31 Jul 2026 15:21:46 +0000
Message-ID: <547796.patch.880a6376dace@nixpkgs.nixlore.dev>
In-Reply-To: <547796@nixpkgs.nixlore.dev>
References: <547796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547796/commits/880a6376dace57144ffba52738ecda9361c5e965
X-GitHub-Login: Mershl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yaru-theme/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ya/yaru-theme/package.nix b/pkgs/by-name/ya/yaru-theme/package.nix
index 9474dfbdde83..98227b06aa43 100644
--- a/pkgs/by-name/ya/yaru-theme/package.nix
+++ b/pkgs/by-name/ya/yaru-theme/package.nix
@@ -10,7 +10,6 @@
   python3,
   gtk3,
   gnome-themes-extra,
-  gtk-engine-murrine,
   humanity-icon-theme,
   hicolor-icon-theme,
 }:
@@ -42,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     humanity-icon-theme
     hicolor-icon-theme
   ];
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
 
   dontDropIconThemeCache = true;
 
