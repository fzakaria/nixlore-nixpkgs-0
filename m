From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgp: 2.6.1 -> 2.7
Date: Mon, 20 Jul 2026 13:15:05 +0000
Message-ID: <543848.patch.9ac6af5377ad@nixpkgs.nixlore.dev>
In-Reply-To: <543848@nixpkgs.nixlore.dev>
References: <543848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543848/commits/9ac6af5377adbb61355bb9ecda1e021bfd51b689
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GPUOpen-Tools/radeon_gpu_profiler/releases/tag/v2.7
---
 pkgs/by-name/rg/rgp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rg/rgp/package.nix b/pkgs/by-name/rg/rgp/package.nix
index e88d88f234ce..1d77069e359f 100644
--- a/pkgs/by-name/rg/rgp/package.nix
+++ b/pkgs/by-name/rg/rgp/package.nix
@@ -28,15 +28,15 @@
 }:
 
 let
-  buildNum = "2025-12-08-1746";
+  buildNum = "2026-05-28-1806";
 in
 stdenv.mkDerivation {
   pname = "rgp";
-  version = "2.6.1";
+  version = "2.7";
 
   src = fetchurl {
     url = "https://gpuopen.com/download/RadeonDeveloperToolSuite-${buildNum}.tgz";
-    hash = "sha256-rfFZPA8DzgP5axSHToEBvhRTgWAejn/z0WlLMectya0=";
+    hash = "sha256-hMUAo72JVfDEv8Rp0/0YZDXX7p8ioVH40WtK/PQnRb8=";
   };
 
   nativeBuildInputs = [
