From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tutanota-desktop: 355.260710.0 -> 355.260720.0
Date: Fri, 24 Jul 2026 19:58:01 +0000
Message-ID: <545357.patch.5e3a123bebcd@nixpkgs.nixlore.dev>
In-Reply-To: <545357@nixpkgs.nixlore.dev>
References: <545357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545357/commits/5e3a123bebcd048bb41e6dc00c857390c284ab82
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tutao/tutanota/releases/tag/tutanota-desktop-release-355.260720.0

Assisted-by: Claude Code (Claude Opus 4.8)
---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index 4bcdbca68547..e3266e3d1778 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "tutanota-desktop";
-  version = "355.260710.0";
+  version = "355.260720.0";
 
   src = fetchurl {
     url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/tutanota-desktop-linux.AppImage";
-    hash = "sha256-HlR9dXXxnXwUTM0Xlovu1+G5rgH87dYxLgbp2qyAFbM=";
+    hash = "sha256-sdKth9sy5yQ9cs4xQg4/zsgdvitxByKl8NCJgo3lL4o=";
   };
 
   extraPkgs = pkgs: [ pkgs.libsecret ];
