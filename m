From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-desktop: update electron 36 -> 37
Date: Wed, 19 Nov 2025 15:32:01 +0000
Message-ID: <463211.patch.5440036a8a10@nixpkgs.nixlore.dev>
In-Reply-To: <463211@nixpkgs.nixlore.dev>
References: <463211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463211/commits/5440036a8a1086e1103e350ba6924785b529da63
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build, as electron_36 is EOL and use of it results in eval
error.

(cherry picked from commit c0886dcd92cf588822859d60dce39ee29c710fdb)
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 6d302b251e2d..ddb5dff1a4f9 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -13,7 +13,7 @@
   cairo,
   pixman,
   libsecret,
-  electron_36,
+  electron_37,
   xcbuild,
   buildPackages,
   callPackage,
@@ -23,7 +23,7 @@
 }:
 
 let
-  electron = electron_36;
+  electron = electron_37;
   yarn-berry = yarn-berry_3;
 
   releaseData = lib.importJSON ./release-data.json;
