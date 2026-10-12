From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spinshare: 3.32.1 -> 3.33.0
Date: Mon, 12 Oct 2026 14:32:36 +0000
Message-ID: <573221.patch.67dd8100e947@nixpkgs.nixlore.dev>
In-Reply-To: <573221@nixpkgs.nixlore.dev>
References: <573221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573221/commits/67dd8100e9473b5bbe3142ac5e0daaf7ce103dfa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spinshare/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spinshare/package.nix b/pkgs/by-name/sp/spinshare/package.nix
index 434b84c9348a..216b36a31982 100644
--- a/pkgs/by-name/sp/spinshare/package.nix
+++ b/pkgs/by-name/sp/spinshare/package.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "spinshare";
-  version = "3.32.1";
+  version = "3.33.0";
 
   src = fetchurl {
     url = "https://github.com/SpinShare/client-next/releases/download/v${version}/SpinShare-${version}-x64.AppImage";
-    hash = "sha256-LJjMel0CsvBf+IgyH7DArj/1oWk/dKpPa1aIED69yeE=";
+    hash = "sha256-/hMKO4MjfkivUueJtM+/RydmGfhn3ZGI4meEX2BLiH4=";
   };
 
   appimageContents = appimageTools.extract {
