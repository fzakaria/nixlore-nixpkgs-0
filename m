From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portfolio: 0.89.0 -> 0.90.0
Date: Tue, 03 Nov 2026 15:22:56 +0000
Message-ID: <582720.patch.949ab0a5618d@nixpkgs.nixlore.dev>
In-Reply-To: <582720@nixpkgs.nixlore.dev>
References: <582720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582720/commits/949ab0a5618d62cb18cdcc3e6f2f3a2252ff2a1e
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/portfolio-performance/portfolio/releases/tag/0.90.0
---
 pkgs/by-name/po/portfolio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/portfolio/package.nix b/pkgs/by-name/po/portfolio/package.nix
index bcdc852ed7ad..fbd819a2e7d3 100644
--- a/pkgs/by-name/po/portfolio/package.nix
+++ b/pkgs/by-name/po/portfolio/package.nix
@@ -48,11 +48,11 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "PortfolioPerformance";
-  version = "0.89.0";
+  version = "0.90.0";
 
   src = fetchurl {
     url = "https://github.com/buchen/portfolio/releases/download/${finalAttrs.version}/PortfolioPerformance-${finalAttrs.version}-linux.gtk.x86_64.tar.gz";
-    hash = "sha256-Ae5m3r8vUvxubD6zU+zf+cs2Kc7b6dMbH3wQO3ULMiw=";
+    hash = "sha256-Ep4ioWEk4lwfkjGGkuyMvJ0xDQD1kyc3iAHMsBi69to=";
   };
 
   nativeBuildInputs = [
