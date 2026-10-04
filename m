From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/35] cudaPackages.libnpp_plus: document lack of CUDA 13 support
Date: Sun, 04 Oct 2026 14:24:43 +0000
Message-ID: <570160.patch.3ab5350856db@nixpkgs.nixlore.dev>
In-Reply-To: <570160@nixpkgs.nixlore.dev>
References: <570160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570160/commits/3ab5350856dbfd355b9dd12f403bc8df29cb6aed
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.10.0 remains the latest release and does not provide CUDA 13 builds.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/cuda-modules/_cuda/manifests/nppplus/README.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/cuda-modules/_cuda/manifests/nppplus/README.md b/pkgs/development/cuda-modules/_cuda/manifests/nppplus/README.md
index 15ca836ce534..98646f420b3c 100644
--- a/pkgs/development/cuda-modules/_cuda/manifests/nppplus/README.md
+++ b/pkgs/development/cuda-modules/_cuda/manifests/nppplus/README.md
@@ -3,3 +3,5 @@
 Link: <https://developer.download.nvidia.com/compute/nppplus/redist/>
 
 Requirements: <https://docs.nvidia.com/cuda/nppplus/>
+
+NOTE: 0.10.0 is the latest release and does not provide CUDA 13 builds.
