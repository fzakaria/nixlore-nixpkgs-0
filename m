From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/23] gnome-initial-setup: 51.0 -> 51.1
Date: Fri, 06 Nov 2026 18:25:14 +0000
Message-ID: <584116.patch.56c5d12f7b7d@nixpkgs.nixlore.dev>
In-Reply-To: <584116@nixpkgs.nixlore.dev>
References: <584116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584116/commits/56c5d12f7b7d1b5d80a0e8a8a6e35a9020199b34
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-initial-setup/-/compare/51.0...51.1
---
 pkgs/by-name/gn/gnome-initial-setup/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-initial-setup/package.nix b/pkgs/by-name/gn/gnome-initial-setup/package.nix
index 51d4f0bda246..32404946fb52 100644
--- a/pkgs/by-name/gn/gnome-initial-setup/package.nix
+++ b/pkgs/by-name/gn/gnome-initial-setup/package.nix
@@ -37,11 +37,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-initial-setup";
-  version = "51.0";
+  version = "51.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-initial-setup/${lib.versions.major finalAttrs.version}/gnome-initial-setup-${finalAttrs.version}.tar.xz";
-    hash = "sha256-IqG2H8z55NqfklRSmE5FjYWzQyP0OZElzTaFT162bMQ=";
+    hash = "sha256-WIMIXTQbLs/24BzHyxrULy89LP9MQxRLR1QsgG/W5oI=";
   };
 
   patches = [
