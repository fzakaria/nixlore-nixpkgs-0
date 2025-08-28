From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 92/99] cudaPackages: remove cudaVersion alias
Date: Thu, 28 Aug 2025 00:24:52 +0000
Message-ID: <437723.patch.14ce577fdd23@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/14ce577fdd237cc2621d21034da91ee0f6e5a2da
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/aliases.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/cuda-modules/aliases.nix b/pkgs/development/cuda-modules/aliases.nix
index 6acf3b21d7b6..b9f3a3187e14 100644
--- a/pkgs/development/cuda-modules/aliases.nix
+++ b/pkgs/development/cuda-modules/aliases.nix
@@ -10,11 +10,6 @@ final: _:
 builtins.mapAttrs mkRenamed {
   # A comment to prevent empty { } from collapsing into a single line
 
-  cudaVersion = {
-    path = "cudaPackages.cudaMajorMinorVersion";
-    package = final.cudaMajorMinorVersion;
-  };
-
   cudatoolkit-legacy-runfile = {
     path = "cudaPackages.cudatoolkit";
     package = final.cudatoolkit;
