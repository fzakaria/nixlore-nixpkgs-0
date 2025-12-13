From: "user" <email@generic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update package name to the correct one
Date: Sat, 13 Dec 2025 01:24:00 +0000
Message-ID: <470318.patch.8fc8be497054@nixpkgs.nixlore.dev>
In-Reply-To: <470318@nixpkgs.nixlore.dev>
References: <470318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470318/commits/8fc8be497054fcda96f2a50ce9cb47cb2ea3c95b
X-GitHub-Login: UndefProphet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix b/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix
index 1fd02c3c5e47..482a6abda5b1 100644
--- a/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix
+++ b/pkgs/by-name/ha/hatsune-miku-linux-cursors/package.nix
@@ -1,7 +1,7 @@
 { lib, stdenvNoCC, fetchurl, nix-update-script, }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "hatsune-miku-cursors";
+  pname = "hatsune-miku-windows-linux-cursors";
   version = "1.2.6";
 
   src = fetchurl {
