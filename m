From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] jsonschema-cli: 0.63.2 -> 0.65.0
Date: Thu, 10 Dec 2026 17:37:30 +0000
Message-ID: <600436.patch.7851ecc3c3d7@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/7851ecc3c3d722ca948038ad23ecf2e380fafb6d
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonschema-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/js/jsonschema-cli/package.nix b/pkgs/by-name/js/jsonschema-cli/package.nix
index 9cfa831a417e..8bc324ca8f1c 100644
--- a/pkgs/by-name/js/jsonschema-cli/package.nix
+++ b/pkgs/by-name/js/jsonschema-cli/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "jsonschema-cli";
-  version = "0.63.2";
+  version = "0.65.0";
   __structuredAttrs = true;
 
   src = fetchCrate {
     pname = "jsonschema-cli";
     inherit (finalAttrs) version;
-    hash = "sha256-lOccdyNWh6tg3HFpXwDwchIyVlsZhyaIkIdCRBmD0ew=";
+    hash = "sha256-mm4YQ73Jd9+gJG6AW6pkt6G+1hIZhJYHOdPpdIPQexo=";
   };
 
-  cargoHash = "sha256-gbqcLCTQembkkIIkYPtOz0x9uDTKszTPOVGdPOJquCw=";
+  cargoHash = "sha256-Auw3s8DQbcJWMjzeqovO+iSwElSuVecu9ywKgW4bX3Q=";
 
   nativeBuildInputs = [
     pkg-config
