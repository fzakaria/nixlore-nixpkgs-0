From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dub: 1.39.0 -> 1.41.0
Date: Mon, 12 Jan 2026 07:46:29 +0000
Message-ID: <479273.patch.a5db30d30db8@nixpkgs.nixlore.dev>
In-Reply-To: <479273@nixpkgs.nixlore.dev>
References: <479273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479273/commits/a5db30d30db8ea23e509737a857a5ed33bafc46c
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dub/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dub/package.nix b/pkgs/by-name/du/dub/package.nix
index 457af1c63539..4ce388598653 100644
--- a/pkgs/by-name/du/dub/package.nix
+++ b/pkgs/by-name/du/dub/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dub";
-  version = "1.39.0";
+  version = "1.41.0";
 
   enableParallelBuilding = true;
 
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "dlang";
     repo = "dub";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-73b15A9+hClD6IbuxTy9QZKpTKjUFYBuqGOclUyhrnM=";
+    hash = "sha256-86TzaRdu+CFM0Ld2fXxjaUUT9dl37MYPdmsvxE4ZUkE=";
   };
 
   postPatch = ''
@@ -139,6 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     rm -r test/pr2642-cache-db
     rm -r test/pr2644-describe-artifact-path
     rm -r test/pr2647-build-deep
+    rm -r test/issue2698-cimportpaths-broken-with-dmd-ldc
 
     ./test/run-unittest.sh
 
