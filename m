From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rura: 1.11.0 -> 1.12.0
Date: Wed, 19 Aug 2026 10:44:49 +0000
Message-ID: <554249.patch.7f5d4032ea5f@nixpkgs.nixlore.dev>
In-Reply-To: <554249@nixpkgs.nixlore.dev>
References: <554249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554249/commits/7f5d4032ea5fb355a9b7e38f295769c76b995cc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rura/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rura/package.nix b/pkgs/by-name/ru/rura/package.nix
index 4085d7b03a43..0424799766f1 100644
--- a/pkgs/by-name/ru/rura/package.nix
+++ b/pkgs/by-name/ru/rura/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rura";
-  version = "1.11.0";
+  version = "1.12.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tlipinski";
     repo = "rura";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oPvO6oCefkyCkhpidfyQzW4ckN2cxSKijdWlKjWc6PU=";
+    hash = "sha256-45SMsNNdI/tzjU9K4sDWteotGF+VUzuRvm5Wk8GZT3w=";
   };
 
-  cargoHash = "sha256-V69RoAhk3Q7RmlgOEhLsoVHofGxY8aT/iZHoWEv47qw=";
+  cargoHash = "sha256-0gVPoTUFruQ7pHshTELl4DF29eXTiNQLsIN1FsWFdzc=";
 
   passthru = {
     updateScript = nix-update-script { };
