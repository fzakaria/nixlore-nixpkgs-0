From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxlint: 1.95.0 -> 1.97.0
Date: Wed, 09 Dec 2026 05:30:09 +0000
Message-ID: <599698.patch.325a5a6e582b@nixpkgs.nixlore.dev>
In-Reply-To: <599698@nixpkgs.nixlore.dev>
References: <599698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599698/commits/325a5a6e582b1b8070a84b580b6b36423c479393
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxlint/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index e9fb9ff1bdd2..54a63a93f118 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -31,25 +31,25 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "oxlint";
-  version = "1.95.0";
+  version = "1.97.0";
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "oxc";
     tag = "oxlint_v${finalAttrs.version}";
-    hash = "sha256-eT/CO5Y276lrSIB7NzSOGlTIquOXbg3SD8Y4zHkUa8k=";
+    hash = "sha256-LzAIBmEPovwPF8JnzxyYUab2nP3YJJAsePURPc3zCNM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-ebYn7XXWIKOTTbhEYaAMidg3NamljMvm+0z7RGq/fdA=";
+    hash = "sha256-tpX4xVQxfBiTPky04fJmazxOXYPoMYpFL88nfRVcW14=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-PZmYvTyFoPI70/4EBifwGquT+tlUx2iEL2tlZScOCN4=";
+    hash = "sha256-Cd94avg5jKT5hxYD0S1pEbBS35w5FfLkjCO5EcDGh+8=";
   };
 
   dontUseCmakeConfigure = true;
