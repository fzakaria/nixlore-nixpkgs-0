From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fosrl-pangolin: 1.27.1 -> 1.27.2
Date: Fri, 04 Dec 2026 20:30:03 +0000
Message-ID: <597637.patch.7c2641b187d9@nixpkgs.nixlore.dev>
In-Reply-To: <597637@nixpkgs.nixlore.dev>
References: <597637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597637/commits/7c2641b187d967a91bf9d01d74d3d7ea691c5bf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fosrl-pangolin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fosrl-pangolin/package.nix b/pkgs/by-name/fo/fosrl-pangolin/package.nix
index db7aa7edd82d..c0669bda7e50 100644
--- a/pkgs/by-name/fo/fosrl-pangolin/package.nix
+++ b/pkgs/by-name/fo/fosrl-pangolin/package.nix
@@ -37,7 +37,7 @@ in
 
 buildNpmPackage (finalAttrs: {
   pname = "pangolin";
-  version = "1.27.1";
+  version = "1.27.2";
   __structuredAttrs = true;
   enableParallelBuilding = true;
 
@@ -45,12 +45,12 @@ buildNpmPackage (finalAttrs: {
     owner = "fosrl";
     repo = "pangolin";
     tag = finalAttrs.version;
-    hash = "sha256-2D9f2sb93c4eTPIH5k/7h6a5uewnha/8N2i2cH7vDiQ=";
+    hash = "sha256-yoUOpwgjDOj0MtzK2NXDhktQkEz42GwCrRgjEleTocI=";
   };
 
   nodejs = nodejs_24;
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-seCi8vqvY/uYD3iVQx5FNxd9AsN6rLNl4ROZ3rbdT0U=";
+  npmDepsHash = "sha256-YTdG8JoVOml+SrIS+G1u35A5jzSZRO39WO4eWuB6UU4=";
   npmFlags = [ "--legacy-peer-deps" ];
 
   nativeBuildInputs = [
