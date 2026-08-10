From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.gtkimageview: drop gtkimageview dependency
Date: Mon, 10 Aug 2026 19:17:15 +0000
Message-ID: <551235.patch.7b665a74ed69@nixpkgs.nixlore.dev>
In-Reply-To: <551235@nixpkgs.nixlore.dev>
References: <551235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551235/commits/7b665a74ed69d2535c4d091efaf905ec19b611b5
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the top-level `gtkimageview` package is getting dropped, so regenerate
to fix this here
---
 pkgs/development/haskell-modules/hackage-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 03e607799d77..3d3319174b22 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -295144,7 +295144,7 @@ self: {
       license = lib.licenses.lgpl21Only;
       hydraPlatforms = lib.platforms.none;
     }
-  ) { inherit (pkgs) gtkimageview; };
+  ) { gtkimageview = null; };
 
   gtkrsync = callPackage (
     {
