From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esp-generate: 1.3.0 -> 1.4.0
Date: Fri, 18 Sep 2026 14:40:43 +0000
Message-ID: <564614.patch.9a741504d3fb@nixpkgs.nixlore.dev>
In-Reply-To: <564614@nixpkgs.nixlore.dev>
References: <564614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564614/commits/9a741504d3fbad3f98eabd135a86b56380414960
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/es/esp-generate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/es/esp-generate/package.nix b/pkgs/by-name/es/esp-generate/package.nix
index 717071741339..4e18e93a152d 100644
--- a/pkgs/by-name/es/esp-generate/package.nix
+++ b/pkgs/by-name/es/esp-generate/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "esp-generate";
-  version = "1.3.0";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "esp-rs";
     repo = "esp-generate";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-aD+FID/YRTsJ0PY5CLpwO0NDg2izNiWEPGKVbKdFy+8=";
+    hash = "sha256-oWWAaos1OwI72AfgadKmtg/QAVV5SI6OKsA1OKHKKbQ=";
   };
 
-  cargoHash = "sha256-I3Yr81Txxp+gnBsP2OY1MWfYZo6O3Okg2YFUfhK8IJo=";
+  cargoHash = "sha256-xzuwgGtWeDif3kH/x9jqw+dmF5iiJgmavKO0k5Fvyxo=";
 
   meta = {
     description = "Template generation tool to create no_std applications targeting Espressif's chips";
