From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] joplin-desktop: use upstream version of electron
Date: Wed, 10 Sep 2025 05:34:57 +0000
Message-ID: <441675.patch.251b7dad5197@nixpkgs.nixlore.dev>
In-Reply-To: <441675@nixpkgs.nixlore.dev>
References: <441675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441675/commits/251b7dad5197b62310bb627765b23c435c1e0689
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #440567

Co-authored-by: HHR2020 <76608828+HHR2020@users.noreply.github.com>
Co-authored-by: Fugi <me@fugi.dev>
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 0c4946e08fc4..67fd4ddf83e2 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -13,7 +13,7 @@
   cairo,
   pixman,
   libsecret,
-  electron,
+  electron_35,
   xcbuild,
   buildPackages,
   callPackage,
@@ -22,6 +22,7 @@
 }:
 
 let
+  electron = electron_35;
   yarn-berry = yarn-berry_4;
 
   releaseData = lib.importJSON ./release-data.json;
