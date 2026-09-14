From: "tellur1an" <claude.ai.antarctic284@passmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tutanota-desktop: 357.260812.1 -> 359.260904.0
Date: Mon, 14 Sep 2026 14:20:52 +0000
Message-ID: <563230.patch.59ee3dfb6700@nixpkgs.nixlore.dev>
In-Reply-To: <563230@nixpkgs.nixlore.dev>
References: <563230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563230/commits/59ee3dfb67004b2e8989a8e8853114e5f8654593
X-GitHub-Login: tellur1an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tutao/tutanota/releases/tag/tutanota-desktop-release-359.260904.0
Signed-off-by: tellur1an <claude.ai.antarctic284@passmail.net>
---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index 812a2000c410..f3f094a904db 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -9,16 +9,16 @@
 
 let
   pname = "tutanota-desktop";
-  version = "357.260812.1";
+  version = "359.260904.0";
 
   linuxSrc = fetchurl {
     url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/tutanota-desktop-linux.AppImage";
-    hash = "sha256-CnOJmmMLYyC4lCY/3WLz+WrdnC7nysDl4JWWL8KAn74=";
+    hash = "sha256-bhgKpOVkx5NdnhbfDawZp3cvE9sjdZYu0TKcUSgi6w4=";
   };
 
   darwinSrc = fetchurl {
     url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/tutanota-desktop-mac.dmg";
-    hash = "sha256-RKwhWXTeVC6NICbXnsuORH3Xdp3qsX/VJPycr0Dnizs=";
+    hash = "sha256-l0M1p/9HNOS7Z0+ljnDeX0eHeyLHc6rM4//EjDsWzo4=";
   };
 
   passthru.updateScript = ./update.sh;
