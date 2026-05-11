From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opencode: 1.14.35 -> 1.14.48
Date: Mon, 11 May 2026 11:09:53 +0000
Message-ID: <519007.patch.a075f1311ce4@nixpkgs.nixlore.dev>
In-Reply-To: <519007@nixpkgs.nixlore.dev>
References: <519007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519007/commits/a075f1311ce40ae1b9008fdc43b38d0b2e53b961
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/anomalyco/opencode/releases/tag/v1.14.48
- https://github.com/anomalyco/opencode/releases/tag/v1.14.47
- https://github.com/anomalyco/opencode/releases/tag/v1.14.46
- https://github.com/anomalyco/opencode/releases/tag/v1.14.45
- https://github.com/anomalyco/opencode/releases/tag/v1.14.44
- https://github.com/anomalyco/opencode/releases/tag/v1.14.43
- https://github.com/anomalyco/opencode/releases/tag/v1.14.42
- https://github.com/anomalyco/opencode/releases/tag/v1.14.41
- https://github.com/anomalyco/opencode/releases/tag/v1.14.40
- https://github.com/anomalyco/opencode/releases/tag/v1.14.39
- https://github.com/anomalyco/opencode/releases/tag/v1.14.38
- https://github.com/anomalyco/opencode/releases/tag/v1.14.37
---
 pkgs/by-name/op/opencode/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 1c3d1a2b63ac..d4bcfb1d45a5 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -16,13 +16,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "1.14.35";
+  version = "1.14.48";
 
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-i2Ct4QC0Tf+UWNWAQoW/IPtRKrVyZSC1/FTzQNpou2g=";
+    hash = "sha256-gyybqabTco+5ZeWv4lCX8t/R9Jm3tYsA8wVvkrxkEYQ=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
@@ -75,7 +75,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # NOTE: Required else we get errors that our fixed-output derivation references store paths
     dontFixup = true;
 
-    outputHash = "sha256-JwkXBlXS4AG0rquzdOSE5Atzm0Hm9UVEBmDMAnTlbyg=";
+    outputHash = "sha256-94uXrhyGqW016U6LPE/xIfZGoDOzyUto5DyQrYYePds=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
