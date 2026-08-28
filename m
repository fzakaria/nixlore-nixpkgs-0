From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vips: 8.18.5 -> 8.18.6
Date: Fri, 28 Aug 2026 15:12:17 +0000
Message-ID: <557432.patch.9ac0326ae84f@nixpkgs.nixlore.dev>
In-Reply-To: <557432@nixpkgs.nixlore.dev>
References: <557432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557432/commits/9ac0326ae84fa2125963ba905563eb863c73fbb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vips/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 2f400acc5762..ed33a61cf8ed 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -58,7 +58,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vips";
-  version = "8.18.5";
+  version = "8.18.6";
 
   outputs = [
     "bin"
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libvips";
     repo = "libvips";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FgAq/YRsPasdVo9l3FjdifsXS8mZbv4Jq3kPZDXg+ZE=";
+    hash = "sha256-x6rreWXZC4DunrDwMTXupIQOcCV73QKKL2e3ER4K610=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
