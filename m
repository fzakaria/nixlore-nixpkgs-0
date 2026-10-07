From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recode: 3.7.16 -> 3.7.17
Date: Wed, 07 Oct 2026 16:06:28 +0000
Message-ID: <571390.patch.259404a637d7@nixpkgs.nixlore.dev>
In-Reply-To: <571390@nixpkgs.nixlore.dev>
References: <571390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571390/commits/259404a637d721ff16f789d8fd7a66c1e865f8d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/recode/package.nix b/pkgs/by-name/re/recode/package.nix
index 515079944865..a5d2d1e47e0f 100644
--- a/pkgs/by-name/re/recode/package.nix
+++ b/pkgs/by-name/re/recode/package.nix
@@ -12,12 +12,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "recode";
-  version = "3.7.16";
+  version = "3.7.17";
 
   # Use official tarball, avoid need to bootstrap/generate build system
   src = fetchurl {
     url = "https://github.com/rrthomas/recode/releases/download/v${finalAttrs.version}/recode-${finalAttrs.version}.tar.gz";
-    hash = "sha256-w9QH9U90uudjYDEgluLtRmIvAchuULCe9Fstk8j8/y0=";
+    hash = "sha256-Gwrr5yg7ef9GvAoG7iH69ltNCzBGMsvIVXIcJVg9jqM=";
   };
 
   nativeBuildInputs = [
