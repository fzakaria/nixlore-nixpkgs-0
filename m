From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] vips_8_17: 8.17.1 -> 8.17.3
Date: Sun, 02 Nov 2025 14:01:01 +0000
Message-ID: <457807.patch.06697f250298@nixpkgs.nixlore.dev>
In-Reply-To: <457807@nixpkgs.nixlore.dev>
References: <457807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457807/commits/06697f2502986eb84bdbaaf08c9ce05fb6be2a62
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: package only exists in stable release
---
 pkgs/by-name/vi/vips/8_17.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vips/8_17.nix b/pkgs/by-name/vi/vips/8_17.nix
index 58fd0b0a1607..a2213c1e1679 100644
--- a/pkgs/by-name/vi/vips/8_17.nix
+++ b/pkgs/by-name/vi/vips/8_17.nix
@@ -52,7 +52,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vips";
-  version = "8.17.1";
+  version = "8.17.3";
 
   outputs = [
     "bin"
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libvips";
     repo = "libvips";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Sc2BWdQIgL/dI0zfbEQVCs3+1QBrLE7BsE3uFHe9C/c=";
+    hash = "sha256-yxjfkb2R3JPHbz0vCG4hkW9Davoc9MUPHL9Cqc+Ik0Y=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
