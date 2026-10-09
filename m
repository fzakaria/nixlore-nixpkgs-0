From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vips: 8.18.6 -> 8.18.7
Date: Fri, 09 Oct 2026 03:51:55 +0000
Message-ID: <571972.patch.af0a49dd969e@nixpkgs.nixlore.dev>
In-Reply-To: <571972@nixpkgs.nixlore.dev>
References: <571972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571972/commits/af0a49dd969e7b969cd6fa6cc0af7cb44f9a01e4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
