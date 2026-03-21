From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] httptoolkit: 1.22.1 -> 1.24.4
Date: Sat, 21 Mar 2026 11:29:52 +0000
Message-ID: <501914.patch.8de7d874cbdb@nixpkgs.nixlore.dev>
In-Reply-To: <501914@nixpkgs.nixlore.dev>
References: <501914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501914/commits/8de7d874cbdb724da6841f09763f0492339df416
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7b9a3e8804948ce59cc4731a58608271ee380c25)
---
 .../ht/httptoolkit/bump-node-abi.patch        | 59 -------------------
 pkgs/by-name/ht/httptoolkit/package.nix       | 18 +++---
 2 files changed, 8 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/by-name/ht/httptoolkit/bump-node-abi.patch

diff --git a/pkgs/by-name/ht/httptoolkit/bump-node-abi.patch b/pkgs/by-name/ht/httptoolkit/bump-node-abi.patch
deleted file mode 100644
index 5c622a036dde..000000000000
--- a/pkgs/by-name/ht/httptoolkit/bump-node-abi.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-diff --git a/package-lock.json b/package-lock.json
-index 8823235..a014292 100644
---- a/package-lock.json
-+++ b/package-lock.json
-@@ -498,10 +498,11 @@
-       }
-     },
-     "node_modules/@electron/rebuild/node_modules/node-abi": {
--      "version": "3.74.0",
--      "resolved": "https://registry.npmjs.org/node-abi/-/node-abi-3.74.0.tgz",
--      "integrity": "sha512-c5XK0MjkGBrQPGYG24GBADZud0NCbznxNx0ZkS+ebUTrmV1qTDxPxSL8zEAPURXSbLRWVexxmP4986BziahL5w==",
-+      "version": "3.77.0",
-+      "resolved": "https://registry.npmjs.org/node-abi/-/node-abi-3.77.0.tgz",
-+      "integrity": "sha512-DSmt0OEcLoK4i3NuscSbGjOf3bqiDEutejqENSplMSFA/gmB8mkED9G4pKWnPl7MDU4rSHebKPHeitpDfyH0cQ==",
-       "dev": true,
-+      "license": "MIT",
-       "dependencies": {
-         "semver": "^7.3.5"
-       },
-@@ -5239,9 +5240,10 @@
-       }
-     },
-     "node_modules/node-abi": {
--      "version": "2.30.0",
--      "resolved": "https://registry.npmjs.org/node-abi/-/node-abi-2.30.0.tgz",
--      "integrity": "sha512-g6bZh3YCKQRdwuO/tSZZYJAw622SjsRfJ2X0Iy4sSOHZ34/sPPdVBn8fev2tj7njzLwuqPw9uMtGsGkO5kIQvg==",
-+      "version": "2.30.1",
-+      "resolved": "https://registry.npmjs.org/node-abi/-/node-abi-2.30.1.tgz",
-+      "integrity": "sha512-/2D0wOQPgaUWzVSVgRMx+trKJRC2UG4SUc4oCJoXx9Uxjtp0Vy3/kt7zcbxHF8+Z/pK3UloLWzBISg72brfy1w==",
-+      "license": "MIT",
-       "dependencies": {
-         "semver": "^5.4.1"
-       }
-@@ -7774,9 +7776,9 @@
-           }
-         },
-         "node-abi": {
--          "version": "3.74.0",
--          "resolved": "https://registry.npmjs.org/node-abi/-/node-abi-3.74.0.tgz",
--          "integrity": "sha512-c5XK0MjkGBrQPGYG24GBADZud0NCbznxNx0ZkS+ebUTrmV1qTDxPxSL8zEAPURXSbLRWVexxmP4986BziahL5w==",
-+          "version": "3.77.0",
-+          "resolved": "https://registry.npmjs.org/node-abi/-/node-abi-3.77.0.tgz",
-+          "integrity": "sha512-DSmt0OEcLoK4i3NuscSbGjOf3bqiDEutejqENSplMSFA/gmB8mkED9G4pKWnPl7MDU4rSHebKPHeitpDfyH0cQ==",
-           "dev": true,
-           "requires": {
-             "semver": "^7.3.5"
-@@ -11329,9 +11331,9 @@
-       "dev": true
-     },
-     "node-abi": {
--      "version": "2.30.0",
--      "resolved": "https://registry.npmjs.org/node-abi/-/node-abi-2.30.0.tgz",
--      "integrity": "sha512-g6bZh3YCKQRdwuO/tSZZYJAw622SjsRfJ2X0Iy4sSOHZ34/sPPdVBn8fev2tj7njzLwuqPw9uMtGsGkO5kIQvg==",
-+      "version": "2.30.1",
-+      "resolved": "https://registry.npmjs.org/node-abi/-/node-abi-2.30.1.tgz",
-+      "integrity": "sha512-/2D0wOQPgaUWzVSVgRMx+trKJRC2UG4SUc4oCJoXx9Uxjtp0Vy3/kt7zcbxHF8+Z/pK3UloLWzBISg72brfy1w==",
-       "requires": {
-         "semver": "^5.4.1"
-       },
diff --git a/pkgs/by-name/ht/httptoolkit/package.nix b/pkgs/by-name/ht/httptoolkit/package.nix
index 49c69b1e5448..0c759847c9cb 100644
--- a/pkgs/by-name/ht/httptoolkit/package.nix
+++ b/pkgs/by-name/ht/httptoolkit/package.nix
@@ -6,30 +6,28 @@
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
-  electron_37,
+  electron_39,
   httptoolkit-server,
 }:
 
 let
-  electron = electron_37;
+  electron = electron_39;
 in
 buildNpmPackage rec {
   pname = "httptoolkit";
-  version = "1.22.1";
+
+  # update together with httptoolkit-server
+  # nixpkgs-update: no auto update
+  version = "1.24.4";
 
   src = fetchFromGitHub {
     owner = "httptoolkit";
     repo = "httptoolkit-desktop";
     tag = "v${version}";
-    hash = "sha256-6iiXOBVtPLdW9MWUcu2Hggm7uPHudASebRPQ34JJTMQ=";
+    hash = "sha256-b1u+DFhxU/ED4GgMHFaF51zNfC+0vIg6ujyA8jIy8AQ=";
   };
 
-  patches = [
-    # generated via running: `npm update node-abi`
-    ./bump-node-abi.patch
-  ];
-
-  npmDepsHash = "sha256-WtnL9Gf1zGWnIjMifh0l3fwaeur+iI1l/Vwta+X6EAM=";
+  npmDepsHash = "sha256-FX8sClJL66zvWEaaw0lmoat7cM396RA8Rq9NgRVh0Vw=";
 
   makeCacheWritable = true;
 
