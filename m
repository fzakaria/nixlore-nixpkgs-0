From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rura: 1.12.0 -> 1.13.0
Date: Sat, 29 Aug 2026 05:41:23 +0000
Message-ID: <557612.patch.44c06248bc75@nixpkgs.nixlore.dev>
In-Reply-To: <557612@nixpkgs.nixlore.dev>
References: <557612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557612/commits/44c06248bc75236a0170d2f917c9379d20e4aedf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rura/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rura/package.nix b/pkgs/by-name/ru/rura/package.nix
index 0424799766f1..ea19086f4274 100644
--- a/pkgs/by-name/ru/rura/package.nix
+++ b/pkgs/by-name/ru/rura/package.nix
@@ -8,17 +8,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rura";
-  version = "1.12.0";
+  version = "1.13.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tlipinski";
     repo = "rura";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-45SMsNNdI/tzjU9K4sDWteotGF+VUzuRvm5Wk8GZT3w=";
+    hash = "sha256-4uq2lD0fMGpWTFlhtIU4Q73Hg/gyg0ClIa3UOJgSps4=";
   };
 
-  cargoHash = "sha256-0gVPoTUFruQ7pHshTELl4DF29eXTiNQLsIN1FsWFdzc=";
+  cargoHash = "sha256-1ZzaJVjDoDwtq4koabwq1/p2TRUBdob7IvG6UBqrZzk=";
 
   passthru = {
     updateScript = nix-update-script { };
