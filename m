From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages.nsight_systems: patchShebangs on all files (fixes #445783)
Date: Tue, 28 Oct 2025 18:16:14 +0000
Message-ID: <456514.patch.6898ae84d684@nixpkgs.nixlore.dev>
In-Reply-To: <456514@nixpkgs.nixlore.dev>
References: <456514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456514/commits/6898ae84d6844a8e6befbbb0a9ab50fec1d4f13e
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/nsight_systems.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/nsight_systems.nix b/pkgs/development/cuda-modules/packages/nsight_systems.nix
index 3f575214a2ef..f043d5887e51 100644
--- a/pkgs/development/cuda-modules/packages/nsight_systems.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_systems.nix
@@ -90,7 +90,7 @@ buildRedist (
       for path in $rmPatterns; do
         rm -r "$path"
       done
-      patchShebangs nsight-systems
+      patchShebangs .
     '';
 
     nativeBuildInputs = [ wrapQtAppsHook ];
