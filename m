From: "Chloe Fling" <chloe@vodalus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update tutanota-desktop package.nix
Date: Tue, 15 Sep 2026 20:26:11 +0000
Message-ID: <563695.patch.db24b07016fd@nixpkgs.nixlore.dev>
In-Reply-To: <563695@nixpkgs.nixlore.dev>
References: <563695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563695/commits/db24b07016fde3c78158f902cadb7e2d9610c25f
X-GitHub-Login: jolenta-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index f0088c68dabe..b1a0852d9765 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "tutanota-desktop";
-  version = "348.260506.0";
+  version = "359.260904.0";
 
   src = fetchurl {
     url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/tutanota-desktop-linux.AppImage";
-    hash = "sha256-SzhC2ZF60SfXugpb4RGHV26jtXRqquznzvgr/h8iUyc=";
+    hash = "sha256-6e180aa4e564c7935d9e16df0dac19a7772f13db2375962ed1329c512822eb0e";
   };
 
   extraPkgs = pkgs: [ pkgs.libsecret ];
