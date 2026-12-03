From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/42] grenedalf: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:39 +0000
Message-ID: <597089.patch.ead42aff8281@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/ead42aff8281ad23d452701961b25ae303de0a7b
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
