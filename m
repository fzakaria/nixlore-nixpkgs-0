From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:37 +0000
Message-ID: <435551.patch.52db18515c0d@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/52db18515c0d3e249f0b76d7d045de842e2f1264
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-base-gcc/package.nix | 13 ++-----------
 1 file changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-base-gcc/package.nix b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
index 7a07f21aeafd..6c0a807c9a69 100644
--- a/pkgs/by-name/gn/gnustep-base-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
@@ -1,8 +1,6 @@
 {
   lib,
   gobjcStdenv,
-  fetchpatch,
-  fetchzip,
   aspell,
   audiofile,
   binutils-unwrapped,
@@ -21,9 +19,7 @@
   libtiff,
   libxml2,
   libxslt,
-  pkg-config,
   portaudio,
-  wrapGNUstepAppsHook,
   gnustep-base
 }:
 
@@ -57,12 +53,7 @@ gobjcStdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    inherit (gnustep-base.meta) changelog homepage license platforms;
-    description = "Implementation of AppKit and Foundation libraries of OPENSTEP and Cocoa";
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      dblsaiko
-      matthewbauer
-    ];
+    inherit (gnustep-base.meta) changelog homepage license platforms maintainers;
+    description = "Implementation of AppKit and Foundation libraries of OPENSTEP and Cocoa (GCC Environment)";
   };
 })
