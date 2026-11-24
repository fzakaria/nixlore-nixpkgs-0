From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-explorer: 0-unstable-2026-11-09 -> 0-unstable-2026-11-23
Date: Tue, 24 Nov 2026 13:55:19 +0000
Message-ID: <592580.patch.d5a8ef88f78a@nixpkgs.nixlore.dev>
In-Reply-To: <592580@nixpkgs.nixlore.dev>
References: <592580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592580/commits/d5a8ef88f78a85a3bd14d971c6212d575b10e8ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/radicle-explorer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-explorer/package.nix b/pkgs/by-name/ra/radicle-explorer/package.nix
index c01897fe2c91..75d1ed523118 100644
--- a/pkgs/by-name/ra/radicle-explorer/package.nix
+++ b/pkgs/by-name/ra/radicle-explorer/package.nix
@@ -10,12 +10,12 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "radicle-explorer";
-  version = "0-unstable-2026-11-09";
+  version = "0-unstable-2026-11-23";
 
   src = fetchFromRadicle {
     seed = "seed.radicle.dev";
     repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
-    rev = "11cf896b903fafc8ff860f8547394d98664ecd99";
+    rev = "90166426ef452298dd2e76b7065fa0a43dea34d1";
     nonConeMode = true;
     sparseCheckout = [
       "/explorer"
@@ -23,10 +23,10 @@ buildNpmPackage (finalAttrs: {
       "/package.json"
       "/shared"
     ];
-    hash = "sha256-aCmK3J+/wnjYFBBXM7vHOPXBnfaqNzC5z9dYIK5+b/4=";
+    hash = "sha256-6piNgPZlpa7vDx9yD4hMACUjjesmODZ5CAirgOaEuQk=";
   };
 
-  npmDepsHash = "sha256-Cz6HoYGzMhVRwPUbw6S7Dh7FwNEO3r2xj7L8k332ZnE=";
+  npmDepsHash = "sha256-snCaZtx4PVot+zo7iH8mLBLEzoGEb+wCfpKzoygXzlU=";
 
   npmWorkspace = "explorer";
 
