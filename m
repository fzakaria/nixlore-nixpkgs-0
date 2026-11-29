From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bento: 1.21.1 -> 1.23.0
Date: Sun, 29 Nov 2026 00:35:21 +0000
Message-ID: <594813.patch.0e1d97f01baa@nixpkgs.nixlore.dev>
In-Reply-To: <594813@nixpkgs.nixlore.dev>
References: <594813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594813/commits/0e1d97f01baafa36e2c9ec48eacf26bc3012c753
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bento/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/bento/package.nix b/pkgs/by-name/be/bento/package.nix
index 7fcb22f05b6d..30e458154ca8 100644
--- a/pkgs/by-name/be/bento/package.nix
+++ b/pkgs/by-name/be/bento/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "bento";
-  version = "1.21.1";
+  version = "1.23.0";
 
   src = fetchFromGitHub {
     owner = "warpstreamlabs";
     repo = "bento";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-CkxTm4fh3Xc12bE2nF9hY1kVK9c5MS450KBAk+UKyQI=";
+    hash = "sha256-DA80TwFY9y5qwKaGOewa/qRxh1/MuclHsyyjqNmPn1w=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-QYLYBv3+q19N2gSUmsvm6GLP++VqCVFJKqRdTbhIWdw=";
+  vendorHash = "sha256-o8/sv8zpF6Ohbhe/+LUcbXlB8T1lx5zmjaTsiGuPcBM=";
 
   subPackages = [
     "cmd/bento"
