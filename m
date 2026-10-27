From: "Daste" <stefankar1000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prisma_7, prisma-engines_7: 7.10.0 -> 7.10.1
Date: Tue, 27 Oct 2026 18:04:23 +0000
Message-ID: <579739.patch.47728a61ba6d@nixpkgs.nixlore.dev>
In-Reply-To: <579739@nixpkgs.nixlore.dev>
References: <579739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579739/commits/47728a61ba6d1c463d5c125ebd8f311707a68297
X-GitHub-Login: Daste745
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prisma-engines_7/package.nix | 4 ++--
 pkgs/by-name/pr/prisma_7/package.nix         | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/prisma-engines_7/package.nix b/pkgs/by-name/pr/prisma-engines_7/package.nix
index c3f9eaa6a3bc..47816e222240 100644
--- a/pkgs/by-name/pr/prisma-engines_7/package.nix
+++ b/pkgs/by-name/pr/prisma-engines_7/package.nix
@@ -11,13 +11,13 @@
 # function correctly.
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "prisma-engines_7";
-  version = "7.10.0";
+  version = "7.10.1";
 
   src = fetchFromGitHub {
     owner = "prisma";
     repo = "prisma-engines";
     tag = finalAttrs.version;
-    hash = "sha256-GRpfrAZrpAgW06v5IaY44JguA1fGyJJ3fxC+pCfg18c=";
+    hash = "sha256-Hzsim5lb36lib6ym+2Twd2VQo3QKU3x5rq867RuvSXQ=";
   };
 
   cargoHash = "sha256-zLl2ErsCTXZVShPFLH94GLJ0q2FrMnfnecnfKD7VDL4=";
diff --git a/pkgs/by-name/pr/prisma_7/package.nix b/pkgs/by-name/pr/prisma_7/package.nix
index bfdbca653c08..52733798bf07 100644
--- a/pkgs/by-name/pr/prisma_7/package.nix
+++ b/pkgs/by-name/pr/prisma_7/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "prisma_7";
-  version = "7.10.0";
+  version = "7.10.1";
 
   src = fetchFromGitHub {
     owner = "prisma";
     repo = "prisma";
     tag = finalAttrs.version;
-    hash = "sha256-VOKqrTD18XaCDQ2l5AgND4L8r4OJ3JXJvFgQJ+h1xUw=";
+    hash = "sha256-hqYjtgr6fAGg44PkEy5XsnMmTrvoQ/JQWySEdCNu5oA=";
   };
 
   nativeBuildInputs = [
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-mhE2TwouRdtg8XTTFCfx8SwImo3vNd5GVcHg01+Xhl0=";
+    hash = "sha256-N7dbJ064+vFRjvCmpz5Fr5Xk3egVXxQo1LDILwgBeGo=";
   };
 
   patchPhase = ''
