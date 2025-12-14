From: "7karni" <7karni@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] istat-menus: 7.10.4 -> 7.20
Date: Sun, 14 Dec 2025 03:48:35 +0000
Message-ID: <470611.patch.618f6af9023f@nixpkgs.nixlore.dev>
In-Reply-To: <470611@nixpkgs.nixlore.dev>
References: <470611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470611/commits/618f6af9023f459725e14c7c54efabdd2203d355
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 139fb487b6cf73d16fd26f49a01df541245977f8)
---
 pkgs/by-name/is/istat-menus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/is/istat-menus/package.nix b/pkgs/by-name/is/istat-menus/package.nix
index b01cbd3a3755..8f1a1391409d 100644
--- a/pkgs/by-name/is/istat-menus/package.nix
+++ b/pkgs/by-name/is/istat-menus/package.nix
@@ -10,11 +10,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "istat-menus";
-  version = "7.10.4";
+  version = "7.20";
 
   src = fetchurl {
     url = "https://cdn.istatmenus.app/files/istatmenus${lib.versions.major finalAttrs.version}/versions/iStatMenus${finalAttrs.version}.zip";
-    hash = "sha256-9fw0J492ywzuKXGR47WAjL6IROCRByCn7KsbQecUU+w=";
+    hash = "sha256-oJApYp7ejtcMrm7CyeohV/euXYkJJ0yCRBW2i5AgcEE=";
   };
 
   sourceRoot = ".";
