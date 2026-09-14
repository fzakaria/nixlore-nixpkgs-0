From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtirpc: 1.3.7 -> 1.3.8
Date: Mon, 14 Sep 2026 00:43:24 +0000
Message-ID: <563051.patch.d1c7ac4ab4de@nixpkgs.nixlore.dev>
In-Reply-To: <563051@nixpkgs.nixlore.dev>
References: <563051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563051/commits/d1c7ac4ab4de14f41796ed2d5645322b4f03f5c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtirpc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtirpc/package.nix b/pkgs/by-name/li/libtirpc/package.nix
index 560039ab7229..7a4295c5ab2a 100644
--- a/pkgs/by-name/li/libtirpc/package.nix
+++ b/pkgs/by-name/li/libtirpc/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libtirpc";
-  version = "1.3.7";
+  version = "1.3.8";
 
   src = fetchurl {
     url = "https://git.linux-nfs.org/?p=steved/libtirpc.git;a=snapshot;h=refs/tags/libtirpc-${
       lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version
     };sf=tgz";
-    hash = "sha256-VGftEr3xzCp8O3oqCjIZozlq599gxN5IsHBRaG37GP4=";
+    hash = "sha256-tvozBL+wAI59mWnpfp/DrkQ3Em0KUBl9rsKXKpp6gIM=";
     name = "${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
   };
 
