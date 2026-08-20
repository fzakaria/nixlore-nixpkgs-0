From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tk-safe: 26.2.6 -> 26.5.1
Date: Thu, 20 Aug 2026 09:22:04 +0000
Message-ID: <554639.patch.2c7680527f36@nixpkgs.nixlore.dev>
In-Reply-To: <554639@nixpkgs.nixlore.dev>
References: <554639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554639/commits/2c7680527f364e4fd838a15461488dffbb5ce920
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tk-safe/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tk/tk-safe/package.nix b/pkgs/by-name/tk/tk-safe/package.nix
index b265e2acb01e..38934e1c4fac 100644
--- a/pkgs/by-name/tk/tk-safe/package.nix
+++ b/pkgs/by-name/tk/tk-safe/package.nix
@@ -21,12 +21,12 @@
 
 stdenv.mkDerivation rec {
   pname = "tk-safe";
-  version = "26.2.6";
-  revision = "29";
+  version = "26.5.1";
+  revision = "31";
 
   src = fetchurl {
     url = "https://api.snapcraft.io/api/v1/snaps/download/rLNeIGEaag0TKFQLO0TxF3ARXg3rcTNx_${revision}.snap";
-    hash = "sha512-XvVXLmzopmzyIavLHcOItIe+wI9ACDTe/YOBYN7z8kAwA8Wlwf3Sz9eFQ2NZ6t25Am022uTI1WP8yi3Lt5fa7g==";
+    hash = "sha512-tJFl21t6sWb5iw5Y7bjKp7opSvkyIhkJQaAp+swY/Ux7THeuOzbpb9Sc6F80iaS13EWByP0QfmZyTupObR9BIQ==";
   };
 
   desktopItems = [
