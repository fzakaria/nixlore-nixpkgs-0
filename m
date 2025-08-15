From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/by-name/ra/radicle-desktop/package.nix
Date: Fri, 15 Aug 2025 20:42:21 +0000
Message-ID: <434069.patch.e9eabdd5c48b@nixpkgs.nixlore.dev>
In-Reply-To: <434069@nixpkgs.nixlore.dev>
References: <434069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434069/commits/e9eabdd5c48ba77dbc21c67f92af53ad23ed681c
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Angel J <78835633+Iamanaws@users.noreply.github.com>
---
 pkgs/by-name/ra/radicle-desktop/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index 2a378c25b2d3..efd4ee8a0d83 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -48,6 +48,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pname = finalAttrs.pname + "-npm-deps";
     npmRoot = finalAttrs.src;
   };
+  
+  npmConfigHook = importNpmLock.npmConfigHook;
 
   cargoHash = "sha256-z5fnwc7EjSvkyu4zTUyAvVfs6quwH2p9VFDK/TdzZJE=";
 
