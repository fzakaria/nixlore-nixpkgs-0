From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cups: 2.4.16 -> 2.4.19
Date: Wed, 06 May 2026 12:34:27 +0000
Message-ID: <517297.patch.84f7c0e3a3ec@nixpkgs.nixlore.dev>
In-Reply-To: <517297@nixpkgs.nixlore.dev>
References: <517297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517297/commits/84f7c0e3a3ec67b2e1b254b0463436749f8612ef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenPrinting/cups/releases/tag/v2.4.17 (8 CVEs)
https://github.com/OpenPrinting/cups/releases/tag/v2.4.18
https://github.com/OpenPrinting/cups/releases/tag/v2.4.19
(cherry picked from commit fe6b3b95c3e35b6abb3c8df2b8c00f7058290a9e)
---
 pkgs/by-name/cu/cups/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index c0d197bf9393..c5ddf3ba28a0 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -25,11 +25,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cups";
-  version = "2.4.16";
+  version = "2.4.19";
 
   src = fetchurl {
     url = "https://github.com/OpenPrinting/cups/releases/download/v${finalAttrs.version}/cups-${finalAttrs.version}-source.tar.gz";
-    hash = "sha256-AzlYcgS0+UKN0FkuswHewL+epuqNzl2WkNVr5YWrqS0=";
+    hash = "sha256-ggmEsSpn+YcFeFquLdE0f+CsCXgoAB1Fg/9kV0rtY4k=";
   };
 
   __structuredAttrs = true;
