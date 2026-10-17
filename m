From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taproot-assets: 0.8.5 -> 0.8.6
Date: Sat, 17 Oct 2026 04:32:09 +0000
Message-ID: <575123.patch.ebea2f1322e4@nixpkgs.nixlore.dev>
In-Reply-To: <575123@nixpkgs.nixlore.dev>
References: <575123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575123/commits/ebea2f1322e48bf86303760c79ada029dc2ec349
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taproot-assets/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/taproot-assets/package.nix b/pkgs/by-name/ta/taproot-assets/package.nix
index fd57fce5cb34..e68edb12788f 100644
--- a/pkgs/by-name/ta/taproot-assets/package.nix
+++ b/pkgs/by-name/ta/taproot-assets/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "taproot-assets";
-  version = "0.8.5";
+  version = "0.8.6";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "taproot-assets";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-38fuzRJ5USxQ8dnMoF9ktmMyCnwV3fTOs5sU27WqSsk=";
+    hash = "sha256-12M92vtM+n+98qu1lmeCdhnVhQmFzp03j+oSNw2yess=";
   };
 
-  vendorHash = "sha256-YpxWfNln7YwpKEINbOVbLf1iHEVCRWXj53tC2DhLI6w=";
+  vendorHash = "sha256-9J17oPH0K1tmhYVDE3dUBje0A5/lz9vDwawW8WrLQK8=";
 
   subPackages = [
     "cmd/tapcli"
