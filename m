From: "Lyn" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] joplin-desktop: unpin electron
Date: Thu, 15 Jan 2026 20:07:00 +0000
Message-ID: <480462.patch.42ed8edc8fb5@nixpkgs.nixlore.dev>
In-Reply-To: <480462@nixpkgs.nixlore.dev>
References: <480462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480462/commits/42ed8edc8fb5ef29000b4c0a6a6d8b61e09678d1
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-desktop/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index ddbced6b47e0..495d65328504 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -13,7 +13,7 @@
   cairo,
   pixman,
   libsecret,
-  electron_37,
+  electron,
   xcbuild,
   buildPackages,
   callPackage,
@@ -23,7 +23,6 @@
 }:
 
 let
-  electron = electron_37;
   yarn-berry = yarn-berry_4;
 
   releaseData = lib.importJSON ./release-data.json;
