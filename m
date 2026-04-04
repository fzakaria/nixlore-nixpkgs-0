From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskellPackages.{beam-duckdb,duckdb-{ffi,simple}}: add Ai-Ya-Ya as maintainer
Date: Sat, 04 Apr 2026 03:54:29 +0000
Message-ID: <506489.patch.c801833eb124@nixpkgs.nixlore.dev>
In-Reply-To: <506489@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489/commits/c801833eb12408fbb3fbda84f84c4f6ed14a62a1
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index f23028f05d10..0985aef2069b 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -101907,8 +101907,7 @@ self: {
         time
       ];
       description = "DuckDB backend for Beam";
-      license = lib.meta.getLicenseFromSpdxId "MIT";
-      hydraPlatforms = lib.platforms.none;
+      license = lib.licensesSpdx."MIT";
       maintainers = [ lib.maintainers.Ai-Ya-Ya ];
     }
   ) { };
@@ -209553,7 +209552,7 @@ self: {
         time
       ];
       description = "Haskell FFI bindings for DuckDB";
-      license = lib.meta.getLicenseFromSpdxId "MPL-2.0";
+      license = lib.licensesSpdx."MPL-2.0";
       maintainers = [ lib.maintainers.Ai-Ya-Ya ];
     }
   ) { inherit (pkgs) duckdb; };
@@ -209641,7 +209640,7 @@ self: {
         uuid
       ];
       description = "Haskell FFI bindings for DuckDB";
-      license = lib.meta.getLicenseFromSpdxId "MPL-2.0";
+      license = lib.licensesSpdx."MPL-2.0";
       maintainers = [ lib.maintainers.Ai-Ya-Ya ];
     }
   ) { };
