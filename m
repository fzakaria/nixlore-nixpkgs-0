From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/34] freecad: fix license
Date: Fri, 13 Nov 2026 11:32:29 +0000
Message-ID: <587622.patch.5a466767c268@nixpkgs.nixlore.dev>
In-Reply-To: <587622@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622/commits/5a466767c26818f11c750e32a4777ffa95bfbc01
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/by-name/fr/freecad/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 2c3837da9731..fe1303647151 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -221,7 +221,7 @@ freecad-utils.makeCustomizable (
         programmer, an experienced CAD user, a student or a teacher, you will feel
         right at home with FreeCAD.
       '';
-      license = lib.licenses.lgpl2Plus;
+      license = lib.licenses.lgpl21Plus;
       maintainers = with lib.maintainers; [
         srounce
         grimmauld
