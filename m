From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxlint: 1.94.0 -> 1.95.0
Date: Sun, 29 Nov 2026 11:17:29 +0000
Message-ID: <594986.patch.432e21ee526f@nixpkgs.nixlore.dev>
In-Reply-To: <594986@nixpkgs.nixlore.dev>
References: <594986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594986/commits/432e21ee526f53a8ded3df0f33eab1ef6f55f09b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxlint/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ox/oxlint/package.nix b/pkgs/by-name/ox/oxlint/package.nix
index 6b788f5f5fdb..e9fb9ff1bdd2 100644
--- a/pkgs/by-name/ox/oxlint/package.nix
+++ b/pkgs/by-name/ox/oxlint/package.nix
@@ -31,25 +31,25 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "oxlint";
-  version = "1.94.0";
+  version = "1.95.0";
 
   src = fetchFromGitHub {
     owner = "oxc-project";
     repo = "oxc";
     tag = "oxlint_v${finalAttrs.version}";
-    hash = "sha256-yhA51CwgFXFUaxIbupoDc/7oyMF46BPoJS9pJco+Sac=";
+    hash = "sha256-eT/CO5Y276lrSIB7NzSOGlTIquOXbg3SD8Y4zHkUa8k=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-KX/eU+QgIUs8dtNnbWAjOGRGXWWRkzYb5Zppwohgwmc=";
+    hash = "sha256-ebYn7XXWIKOTTbhEYaAMidg3NamljMvm+0z7RGq/fdA=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-7PH0zHBmcpIt4OOmG5oZA0WJzeLYPh/5axZQeUNWCWs=";
+    hash = "sha256-PZmYvTyFoPI70/4EBifwGquT+tlUx2iEL2tlZScOCN4=";
   };
 
   dontUseCmakeConfigure = true;
