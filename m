From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] railway: 4.57.1 -> 4.64.0
Date: Mon, 11 May 2026 06:17:29 +0000
Message-ID: <518938.patch.12638d441566@nixpkgs.nixlore.dev>
In-Reply-To: <518938@nixpkgs.nixlore.dev>
References: <518938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518938/commits/12638d44156650f26580b1956cc345990424d87a
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/railwayapp/cli/releases/tag/v4.64.0
Diff: https://github.com/railwayapp/cli/compare/v4.57.1...v4.64.0
---
 pkgs/by-name/ra/railway/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/railway/package.nix b/pkgs/by-name/ra/railway/package.nix
index df29170e19a0..1eeb2d25f313 100644
--- a/pkgs/by-name/ra/railway/package.nix
+++ b/pkgs/by-name/ra/railway/package.nix
@@ -7,16 +7,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "railway";
-  version = "4.57.1";
+  version = "4.64.0";
 
   src = fetchFromGitHub {
     owner = "railwayapp";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DMNOYyiUAnvBrc08qPb7ayXn5gxJzXW/vOLIxRs4D2Y=";
+    hash = "sha256-0Zgdazs6AANKa3QtRHuYmudLpkvMHAzsaTCg3/cSN2o=";
   };
 
-  cargoHash = "sha256-a25cnm+xoCRhgf1gC5GQEELEsltK+hB50eg1dt/CvoI=";
+  cargoHash = "sha256-K1W8tn3Nr/PqWHHHF6mGsNqoAzekjEjqAoa6/4MZKfI=";
 
   nativeBuildInputs = [ pkg-config ];
 
