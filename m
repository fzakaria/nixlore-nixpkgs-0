From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rocmPackages.rocprofiler: update to accept clr.localGpuTargets
Date: Sat, 03 Oct 2026 11:54:40 +0000
Message-ID: <569774.patch.ce54737f2847@nixpkgs.nixlore.dev>
In-Reply-To: <569774@nixpkgs.nixlore.dev>
References: <569774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569774/commits/ce54737f28476bccbe5bd227ef8d029da7d1ffdb
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/rocprofiler/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/rocprofiler/default.nix b/pkgs/development/rocm-modules/rocprofiler/default.nix
index 21b5d4b0e320..399e274ad4b0 100644
--- a/pkgs/development/rocm-modules/rocprofiler/default.nix
+++ b/pkgs/development/rocm-modules/rocprofiler/default.nix
@@ -21,7 +21,7 @@
   mpi,
   gtest,
   python3Packages,
-  gpuTargets ? clr.gpuTargets,
+  gpuTargets ? clr.localGpuTargets or clr.gpuTargets,
 }:
 
 let
