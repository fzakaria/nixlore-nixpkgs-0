From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] gnome-color-manager: Unfreeze update script
Date: Thu, 19 Mar 2026 11:27:17 +0000
Message-ID: <501286.patch.2fcb877b6258@nixpkgs.nixlore.dev>
In-Reply-To: <501286@nixpkgs.nixlore.dev>
References: <501286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501286/commits/2fcb877b625841a1a27ae4ebc4cd3875f0103e75
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See comments in Nixpkgs PR 84734.
---
 pkgs/by-name/gn/gnome-color-manager/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnome-color-manager/package.nix b/pkgs/by-name/gn/gnome-color-manager/package.nix
index e47c1758c426..8c9dbfda42d9 100644
--- a/pkgs/by-name/gn/gnome-color-manager/package.nix
+++ b/pkgs/by-name/gn/gnome-color-manager/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "gnome-color-manager";
-      freeze = true;
+      versionPolicy = "odd-unstable";
     };
   };
 
