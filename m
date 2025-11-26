From: "7karni" <7karni@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [WIP] istat-menus:
Date: Wed, 26 Nov 2025 10:06:07 +0000
Message-ID: <465209.patch.23751cfcbd4c@nixpkgs.nixlore.dev>
In-Reply-To: <465209@nixpkgs.nixlore.dev>
References: <465209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465209/commits/23751cfcbd4c0e865f7184ef0ca5329748c7a4b7
X-GitHub-Login: 7karni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/istat-menus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/is/istat-menus/package.nix b/pkgs/by-name/is/istat-menus/package.nix
index b01cbd3a3755..734c2366a2a7 100644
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
+    hash = lib.fakeHash;
   };
 
   sourceRoot = ".";
