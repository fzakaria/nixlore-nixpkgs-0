From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joplin-desktop: update electron 36 -> 37
Date: Sun, 09 Nov 2025 13:48:26 +0000
Message-ID: <460058.patch.c0886dcd92cf@nixpkgs.nixlore.dev>
In-Reply-To: <460058@nixpkgs.nixlore.dev>
References: <460058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460058/commits/c0886dcd92cf588822859d60dce39ee29c710fdb
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build, as electron_36 is EOL and use of it results in eval
error.
---
 pkgs/by-name/jo/joplin-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index ec93ead2a33d..683875115f42 100644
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
   yarn-berry = yarn-berry_4;
 
   releaseData = lib.importJSON ./release-data.json;
