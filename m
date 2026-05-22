From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sahel-fonts: add pancaek as maintainer
Date: Fri, 22 May 2026 23:23:05 +0000
Message-ID: <523190.patch.14d693c140c7@nixpkgs.nixlore.dev>
In-Reply-To: <523190@nixpkgs.nixlore.dev>
References: <523190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523190/commits/14d693c140c7051cbdd2dc60d193b37d46e2759c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sahel-fonts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/sahel-fonts/package.nix b/pkgs/by-name/sa/sahel-fonts/package.nix
index c3e1d80f009f..f83280a5de74 100644
--- a/pkgs/by-name/sa/sahel-fonts/package.nix
+++ b/pkgs/by-name/sa/sahel-fonts/package.nix
@@ -28,6 +28,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Persian (farsi) Font - فونت (قلم) فارسی ساحل";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ pancaek ];
   };
 })
