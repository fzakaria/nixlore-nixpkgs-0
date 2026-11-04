From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] freetype: adopt by freedesktop team
Date: Wed, 04 Nov 2026 18:36:06 +0000
Message-ID: <583279.patch.11fe1f9a267c@nixpkgs.nixlore.dev>
In-Reply-To: <583279@nixpkgs.nixlore.dev>
References: <583279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583279/commits/11fe1f9a267c40b47bf0296bb088c44e7708ff86
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freetype/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index 5c07d83f9e4b..f4051e64c1e2 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -144,5 +144,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     pkgConfigModules = [ "freetype2" ];
     maintainers = [ ];
+    teams = [ lib.teams.freedesktop ];
   };
 })
