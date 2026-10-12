From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpcs: 0.8.4 -> 0.8.5
Date: Mon, 12 Oct 2026 12:40:58 +0000
Message-ID: <573182.patch.2d60d5197eec@nixpkgs.nixlore.dev>
In-Reply-To: <573182@nixpkgs.nixlore.dev>
References: <573182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573182/commits/2d60d5197eeca31a9c7ecc91fa4ac506a913915c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpcs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vp/vpcs/package.nix b/pkgs/by-name/vp/vpcs/package.nix
index 258e79efc224..cf6c68afbcea 100644
--- a/pkgs/by-name/vp/vpcs/package.nix
+++ b/pkgs/by-name/vp/vpcs/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vpcs";
-  version = "0.8.4";
+  version = "0.8.5";
 
   src = fetchFromGitHub {
     owner = "GNS3";
     repo = "vpcs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sWqQDf3xqrr6k7MFXV/9K9KdsEAvftsDkGlSUhA5CmY=";
+    hash = "sha256-8urJy4eKHF3CSQtZ4bksNHnRx9KNVb1OYYjDNMTf0ZI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
