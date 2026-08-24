From: "Adib Hanna" <adibhanna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zennotes-desktop: 2.38.0 -> 2.39.0
Date: Mon, 24 Aug 2026 19:37:08 +0000
Message-ID: <556176.patch.29cdc5541c41@nixpkgs.nixlore.dev>
In-Reply-To: <556176@nixpkgs.nixlore.dev>
References: <556176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556176/commits/29cdc5541c41988516295398d497350eb3e82930
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index e6afe21fa7fd..fb92121b1ce9 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.38.0";
-  npmDepsHash = "sha256-MM7Nxs3vUYrp9CBcJbKNjOZy9qEO7nWRfGMBqgfPbHQ=";
+  version = "2.39.0";
+  npmDepsHash = "sha256-AawgTAl0goPI3mkIyHEuV7E4AYR33HNL6bFwqN+yASo=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KLKXdsyiqX308qbM3zGuZOMmGi3UBjO8rYZ9Dcvz+bg=";
+    hash = "sha256-H+cD9Qhgg8BGTXBHI28WZPP40Gk+dMzCnbm2sK8kxqM=";
   };
 
   npmWorkspace = "apps/desktop";
