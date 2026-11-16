From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart-cli: 1.0.14 -> 2.0.0
Date: Mon, 16 Nov 2026 22:28:49 +0000
Message-ID: <589209.patch.fa4e8951e453@nixpkgs.nixlore.dev>
In-Reply-To: <589209@nixpkgs.nixlore.dev>
References: <589209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589209/commits/fa4e8951e45338f011ed6a5fe523dddc1d6ff0a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart-cli/package.nix b/pkgs/by-name/st/stalwart-cli/package.nix
index ac83ad5346e4..7864348f50db 100644
--- a/pkgs/by-name/st/stalwart-cli/package.nix
+++ b/pkgs/by-name/st/stalwart-cli/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart-cli";
-  version = "1.0.14";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "stalwartlabs";
     repo = "cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3SotRkEDIrI3hgYFjAkkKhCZoD/woXreLshBaLr0Y2c=";
+    hash = "sha256-b6HnJ791zZHD8Udave71lig/YFIy4r57p/WXwW0ZeXU=";
   };
 
-  cargoHash = "sha256-/vYb083UVPDZQpDWh16XkMWk+n9081OiV9S1i1om5zQ=";
+  cargoHash = "sha256-tTsPfUXNyc06v3Pw1b0/AgqsPdM02Wlb7lODKzu49V4=";
 
   __structuredAttrs = true;
 
