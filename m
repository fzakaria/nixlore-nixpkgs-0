From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdl: fix homepage
Date: Sat, 14 Nov 2026 00:29:40 +0000
Message-ID: <587910.patch.f2e9142de79a@nixpkgs.nixlore.dev>
In-Reply-To: <587910@nixpkgs.nixlore.dev>
References: <587910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587910/commits/f2e9142de79a0182b1a7a8cf724aa527590883d9
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous URL returns HTTP 404.
---
 pkgs/by-name/gd/gdl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdl/package.nix b/pkgs/by-name/gd/gdl/package.nix
index abe4ff66a618..a5b4613dc997 100644
--- a/pkgs/by-name/gd/gdl/package.nix
+++ b/pkgs/by-name/gd/gdl/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Gnome docking library";
-    homepage = "https://developer.gnome.org/gdl/";
+    homepage = "https://gitlab.gnome.org/Archive/gdl";
     teams = [ lib.teams.gnome ];
     license = lib.licenses.gpl2;
     platforms = lib.platforms.unix;
