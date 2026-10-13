From: "Greg Burd" <greg@burd.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pcompress: 4.4.0 -> 4.5.0
Date: Tue, 13 Oct 2026 01:31:58 +0000
Message-ID: <573443.patch.9f77287341bd@nixpkgs.nixlore.dev>
In-Reply-To: <573443@nixpkgs.nixlore.dev>
References: <573443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573443/commits/9f77287341bd69d59e365ae6e97789d0bb0f86aa
X-GitHub-Login: gburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (claude-fable-5-2)
---
 pkgs/by-name/pc/pcompress/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pc/pcompress/package.nix b/pkgs/by-name/pc/pcompress/package.nix
index 8e4f9cd30db8..58e11a14aac2 100644
--- a/pkgs/by-name/pc/pcompress/package.nix
+++ b/pkgs/by-name/pc/pcompress/package.nix
@@ -19,14 +19,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pcompress";
-  version = "4.4.0";
+  version = "4.5.0";
 
   # The release tarball bundles the pinned lz4, zstd, libbsc and libarchive
   # sources (git submodules); pcompress patches libarchive and builds them
   # in-tree. GitHub's auto-generated archives omit the submodules.
   src = fetchurl {
     url = "https://github.com/gburd/pcompress/releases/download/v${finalAttrs.version}/pcompress-${finalAttrs.version}.tar.gz";
-    hash = "sha256-NtJ+Yhqivl3XyxOxLN9sS4QMCfD4Qcpa/B1cANqQhT0=";
+    hash = "sha256-8AjamocmgY02C0WGU5/+xo4kfCiXkIaAswOchW1m6FE=";
   };
 
   nativeBuildInputs = [
