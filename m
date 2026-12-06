From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] grenedalf: libz -> zlib
Date: Sun, 06 Dec 2026 01:23:40 +0000
Message-ID: <598159.patch.821e62970b69@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/821e62970b6989bba82455738e2b1711d875b7f7
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ead42aff8281ad23d452701961b25ae303de0a7b)
---
 pkgs/by-name/gr/grenedalf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grenedalf/package.nix b/pkgs/by-name/gr/grenedalf/package.nix
index 115c0f0d6dd6..da166e14bed7 100644
--- a/pkgs/by-name/gr/grenedalf/package.nix
+++ b/pkgs/by-name/gr/grenedalf/package.nix
@@ -5,7 +5,7 @@
   cmake,
   autoconf,
   pkg-config,
-  libz,
+  zlib,
   bzip2,
   xz,
   libdeflate,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libz
+    zlib
     bzip2
     xz
     libdeflate
