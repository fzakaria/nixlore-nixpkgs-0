From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rgp: 2.5 -> 2.6
Date: Fri, 07 Nov 2025 11:22:44 +0000
Message-ID: <459429.patch.26905a6164c5@nixpkgs.nixlore.dev>
In-Reply-To: <459429@nixpkgs.nixlore.dev>
References: <459429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459429/commits/26905a6164c59066bfe4d4fd6abfd841bab0ec03
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GPUOpen-Tools/radeon_gpu_profiler/releases/tag/v2.6
---
 pkgs/development/tools/rgp/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
index 57239437c85b..427662df90a8 100644
--- a/pkgs/development/tools/rgp/default.nix
+++ b/pkgs/development/tools/rgp/default.nix
@@ -27,15 +27,15 @@
 }:
 
 let
-  buildNum = "2025-06-12-1681";
+  buildNum = "2025-10-29-1732";
 in
 stdenv.mkDerivation {
   pname = "rgp";
-  version = "2.5";
+  version = "2.6";
 
   src = fetchurl {
-    url = "https://gpuopen.com/download/radeon-developer-tool-suite/RadeonDeveloperToolSuite-${buildNum}.tgz";
-    hash = "sha256-e7IxoaZi77klrihRO6vDh1o2Clj5lNsVlzQ7btgLsu4=";
+    url = "https://gpuopen.com/download/RadeonDeveloperToolSuite-${buildNum}.tgz";
+    hash = "sha256-iqdfVAG0ARPfjkJEtX7v2hpDnf3k60nAvQ+AZzcFnBM=";
   };
 
   nativeBuildInputs = [
