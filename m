From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode{,-desktop}: 1.14.33 -> 1.14.40
Date: Thu, 07 May 2026 14:14:37 +0000
Message-ID: <517698.patch.1284b579cf13@nixpkgs.nixlore.dev>
In-Reply-To: <517698@nixpkgs.nixlore.dev>
References: <517698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517698/commits/1284b579cf1302af107247412880ad96fbcd9682
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/anomalyco/opencode/releases/tag/v1.14.40
- https://github.com/anomalyco/opencode/releases/tag/v1.14.39
- https://github.com/anomalyco/opencode/releases/tag/v1.14.38
- https://github.com/anomalyco/opencode/releases/tag/v1.14.37
- https://github.com/anomalyco/opencode/releases/tag/v1.14.35
- https://github.com/anomalyco/opencode/releases/tag/v1.14.34
---
 pkgs/by-name/op/opencode/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index d7b84a5b06f9..7f28fd9e3d48 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -16,13 +16,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "1.14.33";
+  version = "1.14.40";
 
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bnAV1ApOYZngG59fxFKrGN0jmBKWKnjktsbKJiEOaSo=";
+    hash = "sha256-8M7IaLDgh/vapPV38ml/cyxsu77E2SxA4eYP+PuUnEM=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
@@ -75,7 +75,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # NOTE: Required else we get errors that our fixed-output derivation references store paths
     dontFixup = true;
 
-    outputHash = "sha256-dbpqhVcjWr+puZhV0x7pR38iMjjZdbrJydKJ/qJfDeY=";
+    outputHash = "sha256-icYqd0Oz7NCbNoVZPySm1RpatLcFIxyb1XTt6M7s0N8=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
