From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] cinnamon-menus: fix license
Date: Sat, 05 Sep 2026 01:59:36 +0000
Message-ID: <560078.patch.606b15dc306d@nixpkgs.nixlore.dev>
In-Reply-To: <560078@nixpkgs.nixlore.dev>
References: <560078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560078/commits/606b15dc306dce90de33570594366092ecd4a4bd
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ci/cinnamon-menus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ci/cinnamon-menus/package.nix b/pkgs/by-name/ci/cinnamon-menus/package.nix
index 9900ff162e47..aa6055ebd7ed 100644
--- a/pkgs/by-name/ci/cinnamon-menus/package.nix
+++ b/pkgs/by-name/ci/cinnamon-menus/package.nix
@@ -37,8 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/linuxmint/cinnamon-menus";
     description = "Menu system for the Cinnamon project";
     license = [
-      lib.licenses.gpl2
-      lib.licenses.lgpl2
+      lib.licenses.gpl2Plus # All files
+      lib.licenses.lgpl2Plus # Debian package definitions
     ];
     platforms = lib.platforms.linux;
     teams = [ lib.teams.cinnamon ];
