From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taproot-assets: 0.8.8 -> 0.8.9
Date: Wed, 25 Nov 2026 13:31:48 +0000
Message-ID: <593068.patch.42cbb468877a@nixpkgs.nixlore.dev>
In-Reply-To: <593068@nixpkgs.nixlore.dev>
References: <593068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593068/commits/42cbb468877adba0319e83399ef570d7cc3dcdbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taproot-assets/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/taproot-assets/package.nix b/pkgs/by-name/ta/taproot-assets/package.nix
index f1a0d1455a21..911546bcf472 100644
--- a/pkgs/by-name/ta/taproot-assets/package.nix
+++ b/pkgs/by-name/ta/taproot-assets/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "taproot-assets";
-  version = "0.8.8";
+  version = "0.8.9";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "taproot-assets";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xJzqltBXkNe8D9Y0e3caTeoUXim00CUib+a7gavC7oc=";
+    hash = "sha256-QvB8Rgtw65LpqXPemATaBWFVG7SVSKohLWFCwa3kOss=";
   };
 
   vendorHash = "sha256-9J17oPH0K1tmhYVDE3dUBje0A5/lz9vDwawW8WrLQK8=";
