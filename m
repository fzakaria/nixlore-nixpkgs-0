From: "Taylor Fausak" <taylor@fausak.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] haskellPackages.cabal-gild: add tfausak as maintainer
Date: Mon, 26 Oct 2026 14:56:25 +0000
Message-ID: <579257.patch.d69c4acaddf4@nixpkgs.nixlore.dev>
In-Reply-To: <579257@nixpkgs.nixlore.dev>
References: <579257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579257/commits/d69c4acaddf4a497d4574fa37b79a2057b42230a
X-GitHub-Login: tfausak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml                |  2 ++
 pkgs/development/haskell-modules/hackage-packages.nix  | 10 ++++++++--
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 4eaeabbce0da..38f499d7f216 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -525,6 +525,8 @@ package-maintainers:
     - rest-rewrite
   terlar:
     - nix-diff
+  tfausak:
+    - cabal-gild
   thielema:
     - accelerate-arithmetic
     - accelerate-fftw
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 2d197da74b19..eb947bd733bf 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -126897,7 +126897,10 @@ self: {
       description = "Formats package descriptions";
       license = lib.meta.getLicenseFromSpdxId "MIT";
       mainProgram = "cabal-gild";
-      maintainers = [ lib.maintainers.turion ];
+      maintainers = [
+        lib.maintainers.tfausak
+        lib.maintainers.turion
+      ];
     }
   ) { };
 
@@ -126955,7 +126958,10 @@ self: {
       license = lib.meta.getLicenseFromSpdxId "MIT";
       hydraPlatforms = lib.platforms.none;
       mainProgram = "cabal-gild";
-      maintainers = [ lib.maintainers.turion ];
+      maintainers = [
+        lib.maintainers.tfausak
+        lib.maintainers.turion
+      ];
     }
   ) { };
 
