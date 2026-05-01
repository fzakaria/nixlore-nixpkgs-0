From: "Justin Chen" <42143810+StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lx-music-desktop: unpin nodejs
Date: Fri, 01 May 2026 12:05:11 +0000
Message-ID: <515399.patch.2dafc1ccfb96@nixpkgs.nixlore.dev>
In-Reply-To: <515399@nixpkgs.nixlore.dev>
References: <515399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515399/commits/2dafc1ccfb9642be3d614d87a999146f764e197f
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lx-music-desktop/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/lx/lx-music-desktop/package.nix b/pkgs/by-name/lx/lx-music-desktop/package.nix
index 25f38a9097e6..69937ffeb004 100644
--- a/pkgs/by-name/lx/lx-music-desktop/package.nix
+++ b/pkgs/by-name/lx/lx-music-desktop/package.nix
@@ -11,7 +11,6 @@
   makeDesktopItem,
 
   electron_40,
-  nodejs_22,
   commandLineArgs ? "",
 }:
 
@@ -64,9 +63,6 @@ buildNpmPackage (finalAttrs: {
     copyDesktopItems
   ];
 
-  # Npm 11 (nodejs 24) can't resolve all dependencies from the prefetched cache.
-  nodejs = nodejs_22;
-
   npmDepsHash = "sha256-iIymnYIAE8rFEa8I2nVt2JrMyRiZL5nBS+HfNoDN1Hk=";
 
   makeCacheWritable = true;
