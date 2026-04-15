From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] railway: 4.36.1 -> 4.65.0
Date: Wed, 15 Apr 2026 11:34:59 +0000
Message-ID: <510275.patch.d68fdc2fbf6d@nixpkgs.nixlore.dev>
In-Reply-To: <510275@nixpkgs.nixlore.dev>
References: <510275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510275/commits/d68fdc2fbf6d340db94e408387c2aa8fd23e11ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/railway/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/railway/package.nix b/pkgs/by-name/ra/railway/package.nix
index 154b61421a32..3abf4f2ec3ad 100644
--- a/pkgs/by-name/ra/railway/package.nix
+++ b/pkgs/by-name/ra/railway/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "railway";
-  version = "4.36.1";
+  version = "4.65.0";
 
   src = fetchFromGitHub {
     owner = "railwayapp";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-PYTkYCggHvLPWy+YcnLJLdznxglBn4hSvMENAFs5GH0=";
+    hash = "sha256-aw6fGaCOT3VTihwI8zik70u3aC/Pxx74++OCUO7YBFc=";
   };
 
-  cargoHash = "sha256-ZxU/vq/A6O4ziEfLUSeQlwQLZEMnE1wnpyfyrYvOs5M=";
+  cargoHash = "sha256-pG4+sl77ovhjfHKfJRk2T2gxe7bd6CcHP52DHEDPoJY=";
 
   nativeBuildInputs = [ pkg-config ];
 
