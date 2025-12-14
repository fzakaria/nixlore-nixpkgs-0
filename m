From: "mivorasu" <221005165+mivorasu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] istat-menus: conform descriptions to the standards
Date: Sun, 14 Dec 2025 03:48:19 +0000
Message-ID: <470610.patch.6c59a6a4094d@nixpkgs.nixlore.dev>
In-Reply-To: <470610@nixpkgs.nixlore.dev>
References: <470610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470610/commits/6c59a6a4094d87b53ee9ebd7610e77555c793025
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee0866bddda29235c7c412a1596cfbe791273a81)
---
 pkgs/by-name/is/istat-menus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/is/istat-menus/package.nix b/pkgs/by-name/is/istat-menus/package.nix
index 5d69f8a53e72..735c129521f1 100644
--- a/pkgs/by-name/is/istat-menus/package.nix
+++ b/pkgs/by-name/is/istat-menus/package.nix
@@ -45,7 +45,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     changelog = "https://bjango.com/mac/istatmenus/versionhistory/";
-    description = "iStat Menus is set of nine separate and highly configurable menu items that let you know exactly what's going on inside your Mac";
+    description = "Set of nine separate and highly configurable menu items that let you know exactly what's going on inside your Mac";
     homepage = "https://bjango.com/mac/istatmenus/";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
