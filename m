From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] gnome-user-docs: 51.0 -> 51.2
Date: Thu, 10 Dec 2026 21:53:13 +0000
Message-ID: <600515.patch.8cc4f6bae547@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/8cc4f6bae547736e7e6854c4c2edd1944dd7955f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215313.fT8MClWdr2GfaUPvXnO9R9d00W3FvHiuOelLzvdqjuM@z>

https://gitlab.gnome.org/GNOME/gnome-user-docs/-/compare/51.0...51.2
---
 pkgs/by-name/gn/gnome-user-docs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-user-docs/package.nix b/pkgs/by-name/gn/gnome-user-docs/package.nix
index d576e93e4be7..faede4502dd0 100644
--- a/pkgs/by-name/gn/gnome-user-docs/package.nix
+++ b/pkgs/by-name/gn/gnome-user-docs/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-user-docs";
-  version = "51.0";
+  version = "51.2";
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-user-docs/${lib.versions.major finalAttrs.version}/gnome-user-docs-${finalAttrs.version}.tar.xz";
-    hash = "sha256-vz69f6HacGF4hLBzkt6NYFMFz+9xwuiDdJywj/DWp9E=";
+    hash = "sha256-B+VBeW5a7SmrOPIu3E4IX3gCX2wU91yHZHJtvf+ql6E=";
   };
 
   strictDeps = true;
