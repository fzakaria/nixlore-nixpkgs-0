From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wmctrl: update meta.homepage
Date: Sun, 14 Sep 2025 07:21:11 +0000
Message-ID: <442828.patch.9b6586e32eb7@nixpkgs.nixlore.dev>
In-Reply-To: <442828@nixpkgs.nixlore.dev>
References: <442828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442828/commits/9b6586e32eb736c600a59496adda48e89e5226d2
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wm/wmctrl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wm/wmctrl/package.nix b/pkgs/by-name/wm/wmctrl/package.nix
index 432238cfe21a..c527f237baf9 100644
--- a/pkgs/by-name/wm/wmctrl/package.nix
+++ b/pkgs/by-name/wm/wmctrl/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [ ./64-bit-data.patch ];
 
   meta = {
-    homepage = "https://sites.google.com/site/tstyblo/wmctrl";
+    homepage = "https://web.archive.org/web/20221116231622/http://tripie.sweb.cz/utils/wmctrl/";
     description = "CLI tool to interact with EWMH/NetWM compatible X Window Managers";
     license = lib.licenses.gpl2Plus;
     platforms = with lib.platforms; all;
