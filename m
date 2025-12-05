From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stardust-xr-protostar: 0.51.1 -> 0.52.0
Date: Fri, 05 Dec 2025 05:40:29 +0000
Message-ID: <468014.patch.f88894502b09@nixpkgs.nixlore.dev>
In-Reply-To: <468014@nixpkgs.nixlore.dev>
References: <468014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468014/commits/f88894502b09506287e3da87e8550137b99ed0e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-protostar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-protostar/package.nix b/pkgs/by-name/st/stardust-xr-protostar/package.nix
index b008528a2a2d..c8dd1990bd08 100644
--- a/pkgs/by-name/st/stardust-xr-protostar/package.nix
+++ b/pkgs/by-name/st/stardust-xr-protostar/package.nix
@@ -7,18 +7,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stardust-xr-protostar";
-  version = "0.51.1";
+  version = "0.52.0";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "protostar";
     rev = finalAttrs.version;
-    hash = "sha256-mL7LnBvc2B9Y56NCDeNyqIDQsuWb4iMehZ7koR1KkX8=";
+    hash = "sha256-0120gB7Rh4RVQx7GeaNn/v81+a8+WymUUvrIP/1oMM0=";
   };
 
   env.STARDUST_RES_PREFIXES = "${finalAttrs.src}/res";
 
-  cargoHash = "sha256-6NiEKm6m4xX6ZSF9Gp7APG/lku3fKoobPSS4AodjCI8=";
+  cargoHash = "sha256-1p5E+J1Axtan/fMRSlix0/dPCJACVwpdqsmRc29kumE=";
 
   __structuredAttrs = true;
   strictDeps = true;
