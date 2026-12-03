From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wrangler: 4.168.0 -> 4.170.0
Date: Thu, 03 Dec 2026 18:31:41 +0000
Message-ID: <597164.patch.988a1899a776@nixpkgs.nixlore.dev>
In-Reply-To: <597164@nixpkgs.nixlore.dev>
References: <597164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597164/commits/988a1899a77628d9cc44717c7d7812acf3372a84
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wr/wrangler/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
index 42de1b8db122..967ca3a95e59 100644
--- a/pkgs/by-name/wr/wrangler/package.nix
+++ b/pkgs/by-name/wr/wrangler/package.nix
@@ -20,13 +20,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wrangler";
-  version = "4.168.0";
+  version = "4.170.0";
 
   src = fetchFromGitHub {
     owner = "cloudflare";
     repo = "workers-sdk";
     rev = "wrangler@${finalAttrs.version}";
-    hash = "sha256-h3HJ28PebJda8L1iYyfB4y32HT5Wjq+9gWOD2Low95g=";
+    hash = "sha256-gfR4gmHvjVq5ce8iaBV/ByqefrOTWjjt/K3WevKA7Ng=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-y9vVWvFR/K0LUnpDb4V3sip1LKZC7oroTeclJYAODLE=";
+    hash = "sha256-QuYIYpmns9QSGiNgbH/K8DRv2N+29nmoGibk+RfIS+s=";
   };
   # pnpm packageManager version in workers-sdk root package.json may not match nixpkgs
   postPatch = ''
