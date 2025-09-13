From: "Fugi" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-desktop: use electron_36
Date: Sat, 13 Sep 2025 16:16:49 +0000
Message-ID: <442657.patch.5f619c0c3ccb@nixpkgs.nixlore.dev>
In-Reply-To: <442657@nixpkgs.nixlore.dev>
References: <442657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442657/commits/5f619c0c3ccbc17946cc117599d26c2e1b829588
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 67fd4ddf83e2..c10240aef404 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -13,7 +13,7 @@
   cairo,
   pixman,
   libsecret,
-  electron_35,
+  electron_36,
   xcbuild,
   buildPackages,
   callPackage,
@@ -22,7 +22,7 @@
 }:
 
 let
-  electron = electron_35;
+  electron = electron_36;
   yarn-berry = yarn-berry_4;
 
   releaseData = lib.importJSON ./release-data.json;
