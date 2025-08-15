From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/by-name/ra/radicle-desktop/package.nix
Date: Fri, 15 Aug 2025 20:42:22 +0000
Message-ID: <434069.patch.eddddd63c9da@nixpkgs.nixlore.dev>
In-Reply-To: <434069@nixpkgs.nixlore.dev>
References: <434069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434069/commits/eddddd63c9da589f0e839396f734028670517fde
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Angel J <78835633+Iamanaws@users.noreply.github.com>
---
 pkgs/by-name/ra/radicle-desktop/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index efd4ee8a0d83..eb1e4ad2eccf 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -56,7 +56,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     cargo-tauri.hook
     nodejs
-    importNpmLock.npmConfigHook
     pkg-config
     wrapGAppsHook4
   ];
