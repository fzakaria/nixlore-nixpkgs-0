From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xremap: 0.15.19 -> 0.15.20
Date: Sat, 05 Dec 2026 12:33:45 +0000
Message-ID: <597913.patch.c31fb428a39d@nixpkgs.nixlore.dev>
In-Reply-To: <597913@nixpkgs.nixlore.dev>
References: <597913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597913/commits/c31fb428a39dc1e7c632aa1c0362c83f6ed5bfd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xremap/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xr/xremap/package.nix b/pkgs/by-name/xr/xremap/package.nix
index 7a52798abb6d..cd19174674ce 100644
--- a/pkgs/by-name/xr/xremap/package.nix
+++ b/pkgs/by-name/xr/xremap/package.nix
@@ -68,13 +68,13 @@ assert (
 );
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xremap${variant.suffix or ""}";
-  version = "0.15.19";
+  version = "0.15.20";
 
   src = fetchFromGitHub {
     owner = "xremap";
     repo = "xremap";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nKnhFBw02VLzJcMOWGNXMa6wHMnlwVUa2R6BP4DOtL8=";
+    hash = "sha256-ZrHoxnm5R2dtxvIGlG49PW+pKlY5/dcVPcKfpratvGE=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -82,7 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildNoDefaultFeatures = true;
   buildFeatures = variant.features;
 
-  cargoHash = "sha256-kYSFBfQB0muM9+xRaqCKMH5Qxm0ieWl1uvOF/YePwJE=";
+  cargoHash = "sha256-p8EMQ98uqzTVHYkMr5Zt7QzQP+aUzk7UeUhcOHFB6tM=";
 
   passthru = lib.mapAttrs (name: lib.const (xremap.override { withVariant = name; })) variants;
 
