From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_xanmod_{stable,latest}: remove patch included in 7.3
Date: Sat, 07 Nov 2026 17:03:48 +0000
Message-ID: <584576.patch.e99a4dcc9113@nixpkgs.nixlore.dev>
In-Reply-To: <584576@nixpkgs.nixlore.dev>
References: <584576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584576/commits/e99a4dcc911379a4c9a2c3313adb008c1c582d01
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/linux-kernels.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 16c8287cdd18..ddf0b424ade9 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -131,7 +131,6 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
-            kernelPatches.tools_128bit_types
           ];
         };
         linux_xanmod_latest = xanmodKernels {
@@ -139,7 +138,6 @@ in
           kernelPatches = [
             kernelPatches.bridge_stp_helper
             kernelPatches.request_key_helper
-            kernelPatches.tools_128bit_types
           ];
         };
       }
