From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cudaPackages_13: 13.4.3 -> 13.5.0
Date: Wed, 04 Nov 2026 17:17:39 +0000
Message-ID: <583245.patch.0dbe307e8ed9@nixpkgs.nixlore.dev>
In-Reply-To: <583245@nixpkgs.nixlore.dev>
References: <583245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583245/commits/0dbe307e8ed95c3ced2a8653f7a56d062a9b5cd8
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cudaPackages follows cudaPackages_13, so this also makes CUDA 13.5 the
default.

The default CUDA capabilities and the host compiler bounds are the same
as for CUDA 13.4.

Changelog: https://docs.nvidia.com/cuda/archive/13.5.0/cuda-toolkit-release-notes/index.html

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 92efb2d99c11..06d4acbceb2e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1804,7 +1804,7 @@ with pkgs;
 
   cudaPackages_12 = cudaPackages_12_9;
 
-  cudaPackages_13 = cudaPackages_13_4;
+  cudaPackages_13 = cudaPackages_13_5;
 
   cudaPackages = recurseIntoAttrs cudaPackages_13;
 
