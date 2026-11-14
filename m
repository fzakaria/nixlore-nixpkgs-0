From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] rygel: fix update script
Date: Sat, 14 Nov 2026 01:43:18 +0000
Message-ID: <587931.patch.05dd1146935c@nixpkgs.nixlore.dev>
In-Reply-To: <587931@nixpkgs.nixlore.dev>
References: <587931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587931/commits/05dd1146935c61cb4d70244dc074e25a1b6e9f23
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/rygel/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
index bda2af06c695..86c861a1b0b7 100644
--- a/pkgs/by-name/ry/rygel/package.nix
+++ b/pkgs/by-name/ry/rygel/package.nix
@@ -121,7 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "rygel";
-      versionPolicy = "odd-unstable";
     };
     noGtk = rygel.override { withGtk = false; };
   };
