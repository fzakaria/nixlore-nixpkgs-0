From: "Else, Someone" <else@someonex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] maintainers/teams: record cuda as per 2022
Date: Wed, 04 Nov 2026 23:18:41 +0000
Message-ID: <583373.patch.c28b05fd5c8b@nixpkgs.nixlore.dev>
In-Reply-To: <583373@nixpkgs.nixlore.dev>
References: <583373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583373/commits/c28b05fd5c8baa9018288b877446401b837aa016
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recording future missions in subsequent commits
---
 maintainers/team-list.nix | 37 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 4baa2c4a5c53..9933379fa591 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -179,8 +179,43 @@ with lib.maintainers;
     shortName = "Cosmopolitan";
   };
 
+  # Restoration for 2022
   cuda = {
-    github = "cuda-maintainers";
+    shortName = "CUDA";
+    members = [
+      SomeoneSerge
+      # samuela?
+      # Kevin?
+      # Fridh?
+      # knedlesep?
+      # Jon?
+      # dfullmer?
+      # danieldk?
+      # zimbatm?
+      # tomberek?
+      # Whoever sent the email in "add NVIDIA licenses"
+      # et al.
+    ];
+
+    scope = ''
+      Supporting GPU-Accelerated Scientific Computing
+
+      Resolve patchelf exception and NVIDIA ghosting problems.
+      Resolve unfree cache problem.
+      Resolve untested SciComp, HPC, GPGPU, and unfree software problem.
+      Resolve hardware access, SLURM-like resource allocation, scheduling affinity in derivations.
+      Resolve libcuda.problem on NixOS, non-NixOS problem.
+      Resolve cudart-libcuda forward- and backward-compat problem.
+      Resolve stdenv and cc-wrapper compatibility problems, libcuda-libstdc++ problems.
+      Resolve pytorch, tensorflow being unmaintainable.
+      Resolve unaffordable bootstrap problem, rebuild frequency problems.
+      Resolve cudatoolkit and closure size problems.
+      Resolve cmake support problems.
+      Resolve cross problems.
+      Resolve old HPC clusters problems: network fs, no namespaces, no chroot, stat storm.
+      Resolve ld.so "dependency injection"/resolution order, LD_LIBRARY_PATH, RPATH v. RUNPATH, "LD_LIBRARY_OVERRIDE", "LD_LIBRARY_FALLBACK".
+      Et c.
+    '';
   };
 
   darwin = {
