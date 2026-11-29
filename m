From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wofi-power-menu: 0.3.5 -> 0.3.8
Date: Sun, 29 Nov 2026 00:07:41 +0000
Message-ID: <594798.patch.c78fcc34a11a@nixpkgs.nixlore.dev>
In-Reply-To: <594798@nixpkgs.nixlore.dev>
References: <594798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594798/commits/c78fcc34a11a95ef8a4dacb256e6cb42bf42c9f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/wofi-power-menu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/wofi-power-menu/package.nix b/pkgs/by-name/wo/wofi-power-menu/package.nix
index a85db571265d..91ef9af888c6 100644
--- a/pkgs/by-name/wo/wofi-power-menu/package.nix
+++ b/pkgs/by-name/wo/wofi-power-menu/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wofi-power-menu";
-  version = "0.3.5";
+  version = "0.3.8";
 
   src = fetchFromGitHub {
     owner = "szaffarano";
     repo = "wofi-power-menu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5aWlTtFlflj1Ts0NU/afP9dp3+G6Vqgp220YD3q9sps=";
+    hash = "sha256-pB0X9UUqAjBrwLTSLxwr5y8TcFHtYWzvr01SDJtX5mc=";
   };
 
-  cargoHash = "sha256-wTDam0bBFss1DqdJNQ+lFwJUmVCQaIYtgC2wIMFO6sk=";
+  cargoHash = "sha256-MjrSOt/fvbdSOppqUeStEMBomKqLd8p3LmIfl9DVphw=";
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
