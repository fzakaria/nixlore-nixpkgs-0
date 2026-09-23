From: "stefan" <stefan.r.boca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudaPackages_13_4.tensorrt: 10.14.1 -> 10.16.1
Date: Wed, 23 Sep 2026 03:01:16 +0000
Message-ID: <566073.patch.185b6f957acc@nixpkgs.nixlore.dev>
In-Reply-To: <566073@nixpkgs.nixlore.dev>
References: <566073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566073/commits/185b6f957acc756a2c0812e713c7e5f8a444a2a1
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep tensorrt consistent with the other CUDA 13 package sets and avoid
CVE-2026-24188.
---
 pkgs/top-level/cuda-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
index c601c3243476..4521d95ba6ac 100644
--- a/pkgs/top-level/cuda-packages.nix
+++ b/pkgs/top-level/cuda-packages.nix
@@ -218,7 +218,7 @@ let
       nvpl = "25.5";
       nvtiff = "0.5.1";
       tensorrt =
-        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.14.1";
+        if hasPreThorJetsonCudaCapability requestedJetsonCudaCapabilities then "10.7.0" else "10.16.1";
     };
 in
 {
