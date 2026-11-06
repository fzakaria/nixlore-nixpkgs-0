From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lldpd: 1.0.22 -> 1.0.23
Date: Fri, 06 Nov 2026 17:10:53 +0000
Message-ID: <584092.patch.dd6d3d5e8b50@nixpkgs.nixlore.dev>
In-Reply-To: <584092@nixpkgs.nixlore.dev>
References: <584092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584092/commits/dd6d3d5e8b50f2c09a8507f0b616dab987df5e24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/lldpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ll/lldpd/package.nix b/pkgs/by-name/ll/lldpd/package.nix
index d3f4f92ee20c..15e1773e7a88 100644
--- a/pkgs/by-name/ll/lldpd/package.nix
+++ b/pkgs/by-name/ll/lldpd/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lldpd";
-  version = "1.0.22";
+  version = "1.0.23";
 
   src = fetchurl {
     url = "https://media.luffy.cx/files/lldpd/lldpd-${finalAttrs.version}.tar.gz";
-    hash = "sha256-lYeUDtIxSoZ3TFSZ89+xOo64YjKmLSQ6g6HwmIaEjgM=";
+    hash = "sha256-tl/DgOIGOj+xVVX0E/GSpjAG9v0Mgf1STjpDhRcAxIs=";
   };
 
   configureFlags = [
