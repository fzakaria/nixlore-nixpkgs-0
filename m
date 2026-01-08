From: "Markus Cisler" <hello@markuscisler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adwaita-fonts: set meta.platforms to all
Date: Thu, 08 Jan 2026 21:57:06 +0000
Message-ID: <478211.patch.a4709e5f1dd2@nixpkgs.nixlore.dev>
In-Reply-To: <478211@nixpkgs.nixlore.dev>
References: <478211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478211/commits/a4709e5f1dd2362c804437d15f970ff10e741823
X-GitHub-Login: bl1nk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adwaita-fonts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adwaita-fonts/package.nix b/pkgs/by-name/ad/adwaita-fonts/package.nix
index 1512f1b9ba5f..493e04ccefb9 100644
--- a/pkgs/by-name/ad/adwaita-fonts/package.nix
+++ b/pkgs/by-name/ad/adwaita-fonts/package.nix
@@ -31,7 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Adwaita Sans, a variation of Inter, and Adwaita Mono, Iosevka customized to match Inter";
     homepage = "https://gitlab.gnome.org/GNOME/adwaita-fonts";
     license = lib.licenses.ofl;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.qxrein ];
     teams = [ lib.teams.gnome ];
   };
