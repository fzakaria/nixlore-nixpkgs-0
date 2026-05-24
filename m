From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freefont_ttf: add pancaek as maintainer
Date: Sun, 24 May 2026 21:31:45 +0000
Message-ID: <523782.patch.dbf56fde8df9@nixpkgs.nixlore.dev>
In-Reply-To: <523782@nixpkgs.nixlore.dev>
References: <523782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523782/commits/dbf56fde8df980c0fb3c7bb7b38c92249a5ba645
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freefont_ttf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/freefont_ttf/package.nix b/pkgs/by-name/fr/freefont_ttf/package.nix
index 36ab6cdb1408..e0ed18955d2f 100644
--- a/pkgs/by-name/fr/freefont_ttf/package.nix
+++ b/pkgs/by-name/fr/freefont_ttf/package.nix
@@ -26,6 +26,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/freefont/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ pancaek ];
   };
 })
