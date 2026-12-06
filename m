From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-hub: 2.36.0 -> 2.38.0
Date: Sun, 06 Dec 2026 16:10:47 +0000
Message-ID: <598360.patch.020ae474803c@nixpkgs.nixlore.dev>
In-Reply-To: <598360@nixpkgs.nixlore.dev>
References: <598360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598360/commits/020ae474803c1a2580ae470f95102b975bec2e61
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-hub/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
index 3ebe7ef84b84..b699fbf6fb4b 100644
--- a/pkgs/by-name/an/antigravity-hub/package.nix
+++ b/pkgs/by-name/an/antigravity-hub/package.nix
@@ -45,21 +45,21 @@ let
   sources = {
     x86_64-linux = {
       platform = "linux-x64";
-      hash = "sha256-b+QY8I52DAt/KXXfna7262y8R8ZRYSUTSeDOJVxgj7Y=";
+      hash = "sha256-fkq2mx5QdPr0OOxmkWvFoezjQFRH/h04FbIOve5P4Hs=";
     };
     aarch64-linux = {
       platform = "linux-arm";
-      hash = "sha256-LDIvCnfb0Fkc2qoosb5MpJ5WsTe7NBD0PpxRDlYA2D8=";
+      hash = "sha256-1uGUuN0jeQP0T1chIZNZ1ate9VdnecbdkDhpqn2bqfY=";
     };
     aarch64-darwin = {
       platform = "darwin-arm";
-      hash = "sha256-MnDH2gYZ1HpgVz39eMt+kN3Bby50DxjfmAu+k1l7O80=";
+      hash = "sha256-NuLZUsumgMOS9UxpSFIC69JTNsjnqG6eYkZ8xkVhHAc=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "antigravity-hub";
-  version = "2.36.0";
+  version = "2.38.0";
 
   src =
     let
@@ -183,7 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     # Download URLs embed a build ID next to the version, e.g. `2.12.2-6298742303883264`.
-    buildId = "5596661662220288";
+    buildId = "4725664708952064";
     updateScript = ./update.sh;
   };
 
