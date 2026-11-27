From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] d2: 0.9.0 -> 0.10.0
Date: Fri, 27 Nov 2026 19:25:40 +0000
Message-ID: <594314.patch.95b7cdb97c25@nixpkgs.nixlore.dev>
In-Reply-To: <594314@nixpkgs.nixlore.dev>
References: <594314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594314/commits/95b7cdb97c2510f5162051a8aefef756a176a10a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/d2/d2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index b83f10b1a9b4..a637821bb3de 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -10,20 +10,20 @@
 
 buildGo127Module (finalAttrs: {
   pname = "d2";
-  version = "0.9.0";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "d2lang";
     repo = "d2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HhCktLU43Y/uje038axwO7tNqO353mV/JID223sBtd8=";
+    hash = "sha256-tskJ48dPK2IzS1YQeaIl4hHQdcW1QKXFjDxS8trIRYY=";
   };
 
   # d2renderers/d2raster's TestRasterPackageHasNoIOCapabilities shells out to
   # `go list -mod=readonly -deps`, which bypasses the vendor directory and needs
   # a populated module cache.
   proxyVendor = true;
-  vendorHash = "sha256-6rrFjboeJ2Qln5TxbsJKmyTclIh1gz1X91g5IFjbMKo=";
+  vendorHash = "sha256-TckUA2c/1BmMvQNu+bS+MCVFQdsGsy1Cjxqwkj2dA9M=";
 
   excludedPackages = [
     "./ci"
