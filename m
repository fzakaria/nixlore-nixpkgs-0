From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdarr: 3.10.00 -> 3.11.00
Date: Sun, 06 Dec 2026 18:04:51 +0000
Message-ID: <598398.patch.218705299a01@nixpkgs.nixlore.dev>
In-Reply-To: <598398@nixpkgs.nixlore.dev>
References: <598398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598398/commits/218705299a01d6e7231254e4654cb2dc94426834
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdarr/node.nix    | 6 +++---
 pkgs/by-name/td/tdarr/package.nix | 2 +-
 pkgs/by-name/td/tdarr/server.nix  | 6 +++---
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/td/tdarr/node.nix b/pkgs/by-name/td/tdarr/node.nix
index 456f5b9ced0e..5f1de1b50565 100644
--- a/pkgs/by-name/td/tdarr/node.nix
+++ b/pkgs/by-name/td/tdarr/node.nix
@@ -5,9 +5,9 @@ mkTdarr {
   component = "node";
 
   hashes = {
-    linux_x64 = "sha256-pT0zHp5KGDQp+c0vXsw0lhghrBCH/IAqc0t1tM5zWBM=";
-    linux_arm64 = "sha256-k3doWqSm18KYvksvcCw/fxF3AGfz2KYPzCas1ffLd70=";
-    darwin_arm64 = "sha256-bfwKlZsiQB60BSgKx1AbcE8XJ7lsO+AyQe/a109VU1c=";
+    linux_x64 = "sha256-pgsW0ynmXJhzAEW8/F/FGizDsDti4iVRkPpWFw+78CM=";
+    linux_arm64 = "sha256-WT8Gt0PtBPFW/gDTVYTgCtB3kSGR4agHwpayWHhT6gs=";
+    darwin_arm64 = "sha256-W0hBLYhDOyD2Lps5m9/Bc7pXcdx+kvh/RGLPGuEJ3iU=";
   };
 
   includeInPath = [ ccextractor ];
diff --git a/pkgs/by-name/td/tdarr/package.nix b/pkgs/by-name/td/tdarr/package.nix
index fc154c7693bc..aeef4fa92d8a 100644
--- a/pkgs/by-name/td/tdarr/package.nix
+++ b/pkgs/by-name/td/tdarr/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "3.10.00";
+  version = "3.11.00";
 
   mkTdarr = callPackage ./mktdarr.nix { inherit version; };
   server = callPackage ./server.nix { inherit mkTdarr; };
diff --git a/pkgs/by-name/td/tdarr/server.nix b/pkgs/by-name/td/tdarr/server.nix
index b041e3da1719..21c1858daf01 100644
--- a/pkgs/by-name/td/tdarr/server.nix
+++ b/pkgs/by-name/td/tdarr/server.nix
@@ -5,9 +5,9 @@ mkTdarr {
   component = "server";
 
   hashes = {
-    linux_x64 = "sha256-f+yoe72zIG9MfmNccMfC9r8GNrYG9JNawD+LrxJI1wM=";
-    linux_arm64 = "sha256-dCOzQAoiw84ZoHmKKQN8SMI4vS5LTVGkVetEu3g9cvc=";
-    darwin_arm64 = "sha256-xKscszjhPL0KtEHb9rGUPhHV9ZTtPB5KwgYIlH0Evow=";
+    linux_x64 = "sha256-sb/hE7cIqIS8VUSunvtGz+qiNA1IsVCR1qPCH2tAal0=";
+    linux_arm64 = "sha256-+wUcTwed4855eSktU4wZTRBfuMRszB5T28lmY2z3HYg=";
+    darwin_arm64 = "sha256-xW2qVztJUe+CAihyubwEQsoEThnGau5TtTUQNIYGpCw=";
   };
 
   includeInPath = [ ccextractor ];
