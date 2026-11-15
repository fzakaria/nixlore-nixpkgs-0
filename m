From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freescout: 1.8.241 -> 1.8.251
Date: Sun, 15 Nov 2026 23:18:11 +0000
Message-ID: <588793.patch.a3f38fe912ee@nixpkgs.nixlore.dev>
In-Reply-To: <588793@nixpkgs.nixlore.dev>
References: <588793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588793/commits/a3f38fe912eec78e4c8734504f5db5e73538874e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/freescout-help-desk/freescout/releases/tag/1.8.242
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.243
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.244
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.245
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.246
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.247
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.248
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.249
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.250
https://github.com/freescout-help-desk/freescout/releases/tag/1.8.251

Fixes:
GHSA-3848-qr89-46r9, GHSA-3xfh-rcc6-75fr, GHSA-625r-7399-m8rj,
GHSA-6q4w-p2f4-q8q8, GHSA-7vcv-4xfj-p598, GHSA-c359-7mcr-j3xx,
GHSA-c8rg-2r2h-5vgc, GHSA-cxf4-7mrp-vvpr, GHSA-f9x3-7vq9-cph6,
GHSA-hmhp-3vmh-wr85, GHSA-mm6p-53cp-mcx7, GHSA-qgjh-pmpj-85m6,
GHSA-qp58-4g6r-qq78, GHSA-r79h-87qg-7gr3, GHSA-vcgj-6qfr-7qr6,
GHSA-w3jr-fphw-whgv
---
 pkgs/by-name/fr/freescout/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freescout/package.nix b/pkgs/by-name/fr/freescout/package.nix
index fe16b36fcbcc..9ec084bccdf3 100644
--- a/pkgs/by-name/fr/freescout/package.nix
+++ b/pkgs/by-name/fr/freescout/package.nix
@@ -7,13 +7,13 @@
 stdenv.mkDerivation (finalAttrs: {
   preferLocalBuild = true;
   pname = "freescout";
-  version = "1.8.241";
+  version = "1.8.251";
 
   src = fetchFromGitHub {
     owner = "freescout-help-desk";
     repo = "freescout";
     tag = finalAttrs.version;
-    hash = "sha256-iHg9KSSksV4+ZbCn+aC0ubNDt91CbuZDK3K5Bf7qIi4=";
+    hash = "sha256-10cQP5md6VkAD3PPAuANtHicSiz6adWT0juIZYPUS50=";
   };
 
   patches = [
