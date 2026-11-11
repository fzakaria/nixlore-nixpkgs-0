From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] prowlarr: 2.6.5.5623 -> 2.7.0.5723
Date: Wed, 11 Nov 2026 09:15:13 +0000
Message-ID: <586630.patch.67cc4a3832df@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/67cc4a3832dfce40820937a747659c3467906c6b
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cabf3be15e17d24166d44792f7e7afc39fe6eb08)
---
 pkgs/by-name/pr/prowlarr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prowlarr/package.nix b/pkgs/by-name/pr/prowlarr/package.nix
index 19e3c61a22e2..116ff6fc0a64 100644
--- a/pkgs/by-name/pr/prowlarr/package.nix
+++ b/pkgs/by-name/pr/prowlarr/package.nix
@@ -20,7 +20,7 @@
   applyPatches,
 }:
 let
-  version = "2.6.5.5623";
+  version = "2.7.0.5723";
   # The dotnet8 compatibility patches also change `yarn.lock`, so we must pass
   # the already patched lockfile to `fetchYarnDeps`.
   src = applyPatches {
@@ -28,7 +28,7 @@ let
       owner = "Prowlarr";
       repo = "Prowlarr";
       tag = "v${version}";
-      hash = "sha256-nuF2enxjC12WqlMROg2q85DTzCU3FndhFFRDmKFe60w=";
+      hash = "sha256-CUV49l/UsLPH3AXSzpGWdra4tBU63/faeZGl5GKO2iY=";
     };
     postPatch = ''
       mv src/NuGet.config NuGet.Config
@@ -50,7 +50,7 @@ buildDotnetModule {
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${src}/yarn.lock";
-    hash = "sha256-3V1ywO0eq35+x9I2GyylonEpnsJ80wT7bKLO9FiHchE=";
+    hash = "sha256-mGqLF1njuY7/7TnF2DGPT6TKAAYsGP8ujHX0EDYaXG4=";
   };
 
   postConfigure = ''
