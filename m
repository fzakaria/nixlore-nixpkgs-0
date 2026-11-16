From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvfs: 0-unstable-2026-10-21 -> 0-unstable-2026-11-09
Date: Mon, 16 Nov 2026 13:02:42 +0000
Message-ID: <589002.patch.9a4910c5720f@nixpkgs.nixlore.dev>
In-Reply-To: <589002@nixpkgs.nixlore.dev>
References: <589002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589002/commits/9a4910c5720f5d4e4620c3d7bb3e4c0f924fefb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvfs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openvfs/package.nix b/pkgs/by-name/op/openvfs/package.nix
index b6eb4fec56fa..c4c1b2fa1343 100644
--- a/pkgs/by-name/op/openvfs/package.nix
+++ b/pkgs/by-name/op/openvfs/package.nix
@@ -13,7 +13,7 @@
 #
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvfs";
-  version = "0-unstable-2026-10-21";
+  version = "0-unstable-2026-11-09";
 
   outputs = [
     "out"
@@ -24,8 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "opencloud-eu";
     repo = "openvfs";
-    rev = "c20c0fe4925607cb835a2d98f29632e954c558dd";
-    hash = "sha256-e2r+L1jUV/iSVuVbf9bvgSCiyxbuUvNej+ynZre8+dM=";
+    rev = "e3ea395145da8cfa4d16609310300982a4aeba6b";
+    hash = "sha256-pGBpWcDqKeGT8W8g84RLdKXjYyFV9AAwH/645CrPCw0=";
   };
 
   __structuredAttrs = true;
