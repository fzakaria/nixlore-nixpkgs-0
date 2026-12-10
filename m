From: "kafu-densha" <git@kafu.observer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cups: 2.4.20 -> 2.4.21
Date: Thu, 10 Dec 2026 22:29:58 +0000
Message-ID: <600532.patch.7550854a769b@nixpkgs.nixlore.dev>
In-Reply-To: <600532@nixpkgs.nixlore.dev>
References: <600532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600532/commits/7550854a769bc98acd061b4fbf23ce3e78c03e3e
X-GitHub-Login: kafu-densha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OpenPrinting/cups/compare/v2.4.20...v2.4.21

Changelog: https://github.com/OpenPrinting/cups/blob/v2.4.21/CHANGES.md
(cherry picked from commit a7e8b8436d939f458c5995a24cfce35d1275b178)
---
 pkgs/by-name/cu/cups/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 5edd554325a1..c846cdecc259 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -27,11 +27,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cups";
-  version = "2.4.20";
+  version = "2.4.21";
 
   src = fetchurl {
     url = "https://github.com/OpenPrinting/cups/releases/download/v${finalAttrs.version}/cups-${finalAttrs.version}-source.tar.gz";
-    hash = "sha256-q02c1/PlgGAJHSsklyIj1kAWdfEcSbZav09u8x3qIv8=";
+    hash = "sha256-fsSM8qgYJmox+MOMtMmGxon3d2YF3oOzUqVecoG+pw8=";
   };
 
   __structuredAttrs = true;
