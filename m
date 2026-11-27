From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sing-box: 1.14.4 -> 1.14.5
Date: Fri, 27 Nov 2026 12:06:43 +0000
Message-ID: <594074.patch.c17616089189@nixpkgs.nixlore.dev>
In-Reply-To: <594074@nixpkgs.nixlore.dev>
References: <594074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594074/commits/c17616089189b2e6e6911d646a6a84ba91efc07f
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/SagerNet/sing-box/releases/tag/v1.14.5

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/si/sing-box/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sing-box/package.nix b/pkgs/by-name/si/sing-box/package.nix
index cf0af2c4aeed..4c57a86cc3ea 100644
--- a/pkgs/by-name/si/sing-box/package.nix
+++ b/pkgs/by-name/si/sing-box/package.nix
@@ -19,7 +19,7 @@ assert lib.assertMsg (
 buildGoModule (finalAttrs: {
   pname = "sing-box";
   # NOTE: also update cronet-go
-  version = "1.14.4";
+  version = "1.14.5";
 
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     owner = "SagerNet";
     repo = "sing-box";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1tP0gXUTLGVR32c11nypsZSx2FtBOmKMTJkt+7j/fJU=";
+    hash = "sha256-BID9YMyyqkx4itqzzBU48DFp3ndXU/J5x5kEss3GK4k=";
   };
 
   # Remove distrusted CA certificates from the embedded root stores.
@@ -42,7 +42,7 @@ buildGoModule (finalAttrs: {
       common/certificate/{mozilla,chrome}.go
   '';
 
-  vendorHash = "sha256-xZWWzvyTrbaxqHG1UdKOVLOd5dPf9z6JfPJf3WeTm5Y=";
+  vendorHash = "sha256-oq5JCK4Y6p1YeRDAtPrSC/KcsaN6ioKoYk9k2W5ehNQ=";
 
   tags = [
     "with_gvisor"
