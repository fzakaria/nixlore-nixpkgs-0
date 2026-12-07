From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portfolio: 0.90.0 -> 0.91.0
Date: Mon, 07 Dec 2026 12:59:11 +0000
Message-ID: <598755.patch.970f44d31d5d@nixpkgs.nixlore.dev>
In-Reply-To: <598755@nixpkgs.nixlore.dev>
References: <598755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598755/commits/970f44d31d5da4f72b9f8cb6ec7f74cb6fe05aca
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/portfolio-performance/portfolio/releases/tag/0.91.0
---
 pkgs/by-name/po/portfolio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/portfolio/package.nix b/pkgs/by-name/po/portfolio/package.nix
index fbd819a2e7d3..c5dd63a9a2a1 100644
--- a/pkgs/by-name/po/portfolio/package.nix
+++ b/pkgs/by-name/po/portfolio/package.nix
@@ -48,11 +48,11 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "PortfolioPerformance";
-  version = "0.90.0";
+  version = "0.91.0";
 
   src = fetchurl {
     url = "https://github.com/buchen/portfolio/releases/download/${finalAttrs.version}/PortfolioPerformance-${finalAttrs.version}-linux.gtk.x86_64.tar.gz";
-    hash = "sha256-Ep4ioWEk4lwfkjGGkuyMvJ0xDQD1kyc3iAHMsBi69to=";
+    hash = "sha256-Oz12ufcMYpu0txKKW8VVJUeKSq1xu3hqiIdVLwNTe+M=";
   };
 
   nativeBuildInputs = [
