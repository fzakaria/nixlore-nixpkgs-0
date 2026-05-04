From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] public-sans: add pancaek to maintainers
Date: Mon, 04 May 2026 20:59:53 +0000
Message-ID: <516635.patch.bb8d655251e6@nixpkgs.nixlore.dev>
In-Reply-To: <516635@nixpkgs.nixlore.dev>
References: <516635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516635/commits/bb8d655251e6a12dfbc594aafbb6d5f189443325
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/public-sans/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/public-sans/package.nix b/pkgs/by-name/pu/public-sans/package.nix
index 5fcfd01cfd8a..21c07f4d28d1 100644
--- a/pkgs/by-name/pu/public-sans/package.nix
+++ b/pkgs/by-name/pu/public-sans/package.nix
@@ -27,7 +27,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://public-sans.digital.gov/";
     changelog = "https://github.com/uswds/public-sans/raw/v${finalAttrs.version}/FONTLOG.txt";
     license = lib.licenses.ofl;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ pancaek ];
     platforms = lib.platforms.all;
   };
 })
