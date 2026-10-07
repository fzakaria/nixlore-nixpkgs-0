From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vips: 8.18.6 -> 8.18.7
Date: Wed, 07 Oct 2026 10:53:27 +0000
Message-ID: <571272.patch.29f0d0a08826@nixpkgs.nixlore.dev>
In-Reply-To: <571272@nixpkgs.nixlore.dev>
References: <571272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571272/commits/29f0d0a088264b460de10774af0e620e3360f5a8
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/libvips/libvips/releases/tag/v8.18.7
---
 pkgs/by-name/vi/vips/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index ed33a61cf8ed..af3b6e36f826 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -58,7 +58,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vips";
-  version = "8.18.6";
+  version = "8.18.7";
 
   outputs = [
     "bin"
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libvips";
     repo = "libvips";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x6rreWXZC4DunrDwMTXupIQOcCV73QKKL2e3ER4K610=";
+    hash = "sha256-6fTHAWHcOt0qhZO6xN2CEKO/5W3MEekc6rlbWUyZbeM=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
