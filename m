From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zrythm: gappsWrapperArgs remove XDG_DATA_DIRS
Date: Tue, 06 Oct 2026 07:14:17 +0000
Message-ID: <570791.patch.32359f1ce891@nixpkgs.nixlore.dev>
In-Reply-To: <570791@nixpkgs.nixlore.dev>
References: <570791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570791/commits/32359f1ce89183219375cb9d0f74ed07bbc23313
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zr/zrythm/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/zr/zrythm/package.nix b/pkgs/by-name/zr/zrythm/package.nix
index eac3af69fb29..d25877263252 100644
--- a/pkgs/by-name/zr/zrythm/package.nix
+++ b/pkgs/by-name/zr/zrythm/package.nix
@@ -201,7 +201,6 @@ stdenv.mkDerivation (finalAttrs: {
   preFixup = ''
     gappsWrapperArgs+=(
       --prefix GSETTINGS_SCHEMA_DIR : "$out/share/gsettings-schemas/zrythm-${finalAttrs.version}/glib-2.0/schemas/"
-      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${kdePackages.breeze-icons}/share"
     )
   '';
 
