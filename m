From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-hub: 2.32.1 -> 2.36.0
Date: Fri, 27 Nov 2026 19:36:19 +0000
Message-ID: <594317.patch.4fa9f80d5554@nixpkgs.nixlore.dev>
In-Reply-To: <594317@nixpkgs.nixlore.dev>
References: <594317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594317/commits/4fa9f80d5554be8ab050986297a201232f21ee3a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-hub/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
index 28ec686bebf7..2536b0d948fb 100644
--- a/pkgs/by-name/an/antigravity-hub/package.nix
+++ b/pkgs/by-name/an/antigravity-hub/package.nix
@@ -45,21 +45,21 @@ let
   sources = {
     x86_64-linux = {
       platform = "linux-x64";
-      hash = "sha256-TLLU/qdKdPF8/iUYQbkAJJxa0nKLlh79v3Kdr65/6EI=";
+      hash = "sha256-b+QY8I52DAt/KXXfna7262y8R8ZRYSUTSeDOJVxgj7Y=";
     };
     aarch64-linux = {
       platform = "linux-arm";
-      hash = "sha256-Rz5M8Wrtb18okRgwnxBN6xZQJFOT0PHp0qQLU+cyNsk=";
+      hash = "sha256-LDIvCnfb0Fkc2qoosb5MpJ5WsTe7NBD0PpxRDlYA2D8=";
     };
     aarch64-darwin = {
       platform = "darwin-arm";
-      hash = "sha256-INvz+W9QqqqDoqmrzduB3bkOwHPqDid2c3EmzxzbRjo=";
+      hash = "sha256-MnDH2gYZ1HpgVz39eMt+kN3Bby50DxjfmAu+k1l7O80=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "antigravity-hub";
-  version = "2.32.1";
+  version = "2.36.0";
 
   src =
     let
@@ -183,7 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     # Download URLs embed a build ID next to the version, e.g. `2.12.2-6298742303883264`.
-    buildId = "6001966350991360";
+    buildId = "5596661662220288";
     updateScript = ./update.sh;
   };
 
