From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/26] bonfire: fix `deps.nix` formatting
Date: Fri, 07 Aug 2026 02:46:07 +0000
Message-ID: <550073.patch.f8d805901686@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/f8d8059016863df7c125e1b8e6bc468a1617b7a0
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bo/bonfire/extensions/ember/deps.nix      | 22 +++++++++----------
 .../bonfire/extensions/open_science/deps.nix  | 22 +++++++++----------
 .../bo/bonfire/extensions/social/deps.nix     | 22 +++++++++----------
 3 files changed, 33 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/bo/bonfire/extensions/ember/deps.nix b/pkgs/by-name/bo/bonfire/extensions/ember/deps.nix
index b19aeace8bf0..7c8c91f55ef8 100644
--- a/pkgs/by-name/bo/bonfire/extensions/ember/deps.nix
+++ b/pkgs/by-name/bo/bonfire/extensions/ember/deps.nix
@@ -57,17 +57,17 @@ let
             (extendedPkgs.makeRustPlatform {
               inherit (fenix) cargo rustc;
             }).buildRustPackage
-            {
-              inherit env buildInputs;
-              pname = "${old.beamModuleName}-native";
-              version = old.version;
-              src = nativeDir;
-              cargoLock = {
-                lockFile = "${nativeDir}/Cargo.lock";
-              };
-              nativeBuildInputs = [ extendedPkgs.cmake ] ++ nativeBuildInputs;
-              doCheck = false;
-            }
+              {
+                inherit env buildInputs;
+                pname = "${old.beamModuleName}-native";
+                version = old.version;
+                src = nativeDir;
+                cargoLock = {
+                  lockFile = "${nativeDir}/Cargo.lock";
+                };
+                nativeBuildInputs = [ extendedPkgs.cmake ] ++ nativeBuildInputs;
+                doCheck = false;
+              }
           ).overrideAttrs
             rustlerPrecompiledOverrides.${old.beamModuleName} or { };
 
diff --git a/pkgs/by-name/bo/bonfire/extensions/open_science/deps.nix b/pkgs/by-name/bo/bonfire/extensions/open_science/deps.nix
index 90599c7edeca..8bc0ac21493b 100644
--- a/pkgs/by-name/bo/bonfire/extensions/open_science/deps.nix
+++ b/pkgs/by-name/bo/bonfire/extensions/open_science/deps.nix
@@ -57,17 +57,17 @@ let
             (extendedPkgs.makeRustPlatform {
               inherit (fenix) cargo rustc;
             }).buildRustPackage
-            {
-              inherit env buildInputs;
-              pname = "${old.beamModuleName}-native";
-              version = old.version;
-              src = nativeDir;
-              cargoLock = {
-                lockFile = "${nativeDir}/Cargo.lock";
-              };
-              nativeBuildInputs = [ extendedPkgs.cmake ] ++ nativeBuildInputs;
-              doCheck = false;
-            }
+              {
+                inherit env buildInputs;
+                pname = "${old.beamModuleName}-native";
+                version = old.version;
+                src = nativeDir;
+                cargoLock = {
+                  lockFile = "${nativeDir}/Cargo.lock";
+                };
+                nativeBuildInputs = [ extendedPkgs.cmake ] ++ nativeBuildInputs;
+                doCheck = false;
+              }
           ).overrideAttrs
             rustlerPrecompiledOverrides.${old.beamModuleName} or { };
 
diff --git a/pkgs/by-name/bo/bonfire/extensions/social/deps.nix b/pkgs/by-name/bo/bonfire/extensions/social/deps.nix
index df39cc11f529..72886d26d64b 100644
--- a/pkgs/by-name/bo/bonfire/extensions/social/deps.nix
+++ b/pkgs/by-name/bo/bonfire/extensions/social/deps.nix
@@ -57,17 +57,17 @@ let
             (extendedPkgs.makeRustPlatform {
               inherit (fenix) cargo rustc;
             }).buildRustPackage
-            {
-              inherit env buildInputs;
-              pname = "${old.beamModuleName}-native";
-              version = old.version;
-              src = nativeDir;
-              cargoLock = {
-                lockFile = "${nativeDir}/Cargo.lock";
-              };
-              nativeBuildInputs = [ extendedPkgs.cmake ] ++ nativeBuildInputs;
-              doCheck = false;
-            }
+              {
+                inherit env buildInputs;
+                pname = "${old.beamModuleName}-native";
+                version = old.version;
+                src = nativeDir;
+                cargoLock = {
+                  lockFile = "${nativeDir}/Cargo.lock";
+                };
+                nativeBuildInputs = [ extendedPkgs.cmake ] ++ nativeBuildInputs;
+                doCheck = false;
+              }
           ).overrideAttrs
             rustlerPrecompiledOverrides.${old.beamModuleName} or { };
 
