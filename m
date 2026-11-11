From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nvbandwidth: 0.10.0 -> 0.11.0
Date: Wed, 11 Nov 2026 14:23:59 +0000
Message-ID: <586746.patch.7708230173df@nixpkgs.nixlore.dev>
In-Reply-To: <586746@nixpkgs.nixlore.dev>
References: <586746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586746/commits/7708230173dfa0ed159d272aa1fb58ac929294c9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/nvbandwidth/compare/v0.10.0...v0.11.0

Changelog: https://github.com/NVIDIA/nvbandwidth/blob/v0.11.0/CHANGELOG.md
---
 .../development/cuda-modules/packages/nvbandwidth/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix b/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix
index 276131ac4937..809251ade16c 100644
--- a/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix
+++ b/pkgs/development/cuda-modules/packages/nvbandwidth/package.nix
@@ -21,7 +21,7 @@
 }:
 backendStdenv.mkDerivation (finalAttrs: {
   pname = "nvbandwidth";
-  version = "0.10.0";
+  version = "0.11.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,7 +30,7 @@ backendStdenv.mkDerivation (finalAttrs: {
     owner = "NVIDIA";
     repo = "nvbandwidth";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bmE9EEe4mPzgo2QQucs+gof/NYN0rkvV/4ZxPWP1mMs=";
+    hash = "sha256-XB6uzSBTiXLdietsjFkxrwco6kmFmMnGc921noE002I=";
   };
 
   patches = [
