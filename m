From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] fosrl-pangolin: 1.24.0 -> 1.27.1
Date: Wed, 25 Nov 2026 10:07:56 +0000
Message-ID: <592968.patch.8652e7dfe415@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/8652e7dfe415668a6e7fd96daef3f0f0a513d4b7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 477f54854ebbfb38a853d308309f18755acf54e7)
---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index ae1fdcc9569c..719ab20411b4 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -9,7 +9,7 @@
   edition ? "oss",
   environmentVariables ? { },
   nixosTests,
-  nodejs_22,
+  nodejs_24,
   nix-update-script,
 }:
 
@@ -37,8 +37,7 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.24.0";
-
+  version = "1.27.1";
   __structuredAttrs = true;
   enableParallelBuilding = true;
 
@@ -46,12 +45,12 @@ buildNpmPackage (finalAttrs: {
     owner = "fosrl";
     repo = "pangolin";
     tag = finalAttrs.version;
-    hash = "sha256-EYyqT7yDz1KpkCyb1niOZcSNxkRMJ6LXjuAcXPhemgM=";
+    hash = "sha256-2D9f2sb93c4eTPIH5k/7h6a5uewnha/8N2i2cH7vDiQ=";
   };
 
-  nodejs = nodejs_22;
+  nodejs = nodejs_24;
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-nWlIy+1m6IJuGaXV3U1ampTL9Xvxj7jONuJ0ecGAU3g=";
+  npmDepsHash = "sha256-seCi8vqvY/uYD3iVQx5FNxd9AsN6rLNl4ROZ3rbdT0U=";
   npmFlags = [ "--legacy-peer-deps" ];
 
   nativeBuildInputs = [
