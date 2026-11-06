From: "Mix" <32300164+mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] powertop-macos: 1.3.7 -> 1.4.4
Date: Fri, 06 Nov 2026 04:09:56 +0000
Message-ID: <583860.patch.32a88e4cfc32@nixpkgs.nixlore.dev>
In-Reply-To: <583860@nixpkgs.nixlore.dev>
References: <583860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583860/commits/32a88e4cfc327ade0668f536c31c73c9ee1a7b3c
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kDolphin/PowerTop/releases/tag/v1.4.4
Diff: https://github.com/kDolphin/PowerTop/compare/v1.3.7...v1.4.4

Assisted-by: Claude Code:claude-opus-5-5
---
 pkgs/by-name/po/powertop-macos/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/powertop-macos/package.nix b/pkgs/by-name/po/powertop-macos/package.nix
index bbad222196af..0497926c56ed 100644
--- a/pkgs/by-name/po/powertop-macos/package.nix
+++ b/pkgs/by-name/po/powertop-macos/package.nix
@@ -10,14 +10,14 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "powertop-macos";
-  version = "1.3.7";
+  version = "1.4.4";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://github.com/kDolphin/PowerTop/releases/download/v${finalAttrs.version}/PowerTop.zip";
-    hash = "sha256-rwzwCIwyXI9RKSFC4OaNGJZS16zeaw1WpY8ntctDssQ=";
+    hash = "sha256-sRfQzBWx94oFudxXQqzmUIRGLYZTuSLI7sp/NyeBop0=";
   };
 
   nativeBuildInputs = [
