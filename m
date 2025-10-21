From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] cudaPackages.nsight_compute: don't use qt6.full
Date: Tue, 21 Oct 2025 10:14:34 +0000
Message-ID: <454156.patch.699f3b3fd85a@nixpkgs.nixlore.dev>
In-Reply-To: <454156@nixpkgs.nixlore.dev>
References: <454156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454156/commits/699f3b3fd85abc0594da688ce891f3502ca15e43
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix b/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix
index 2865b0e2fecc..bc7c5f1784db 100644
--- a/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix
+++ b/pkgs/development/cuda-modules/_cuda/fixups/nsight_compute.nix
@@ -32,7 +32,7 @@ in
     ++ [
       qtwayland
       qtwebview
-      (qt6.qtwebengine or qt6.full)
+      qt6.qtwebengine
       rdma-core
     ]
     ++ lib.optionals (cudaOlder "12.7") [
