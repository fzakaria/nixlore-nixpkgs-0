From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sing-box: 1.14.4 -> 1.14.5
Date: Fri, 27 Nov 2026 08:48:54 +0000
Message-ID: <594021.patch.023b986c4780@nixpkgs.nixlore.dev>
In-Reply-To: <594021@nixpkgs.nixlore.dev>
References: <594021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594021/commits/023b986c4780fa0e9da436f112df4ff0860a4ea4
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SagerNet/sing-box/compare/v1.14.4...v1.14.5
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
