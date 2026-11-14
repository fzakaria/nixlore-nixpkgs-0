From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] nautilus: add cpe information
Date: Sat, 14 Nov 2026 00:10:57 +0000
Message-ID: <587903.patch.5167f572fd62@nixpkgs.nixlore.dev>
In-Reply-To: <587903@nixpkgs.nixlore.dev>
References: <587903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587903/commits/5167f572fd62932b37b44f51f3d125522a23b206
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nautilus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index 1c30f66248f2..2342c0a2118d 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -139,6 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "File manager for GNOME";
     homepage = "https://apps.gnome.org/Nautilus/";
     license = lib.licenses.gpl3Plus;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "gnome" finalAttrs.version;
     platforms = lib.platforms.linux;
     teams = [ lib.teams.gnome ];
     mainProgram = "nautilus";
