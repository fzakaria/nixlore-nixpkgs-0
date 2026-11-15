From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cudaPakages.nccl-ep: add _81reap as maintainer
Date: Sun, 15 Nov 2026 22:23:23 +0000
Message-ID: <588778.patch.9c085cc2aaa5@nixpkgs.nixlore.dev>
In-Reply-To: <588778@nixpkgs.nixlore.dev>
References: <588778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588778/commits/9c085cc2aaa5a0b71ba01cebfac8772f49e9926e
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/nccl-ep.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/nccl-ep.nix b/pkgs/development/cuda-modules/packages/nccl-ep.nix
index 49947e0110c1..6f080747696e 100644
--- a/pkgs/development/cuda-modules/packages/nccl-ep.nix
+++ b/pkgs/development/cuda-modules/packages/nccl-ep.nix
@@ -90,7 +90,10 @@ backendStdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/NVIDIA/nccl-extensions/tree/main/nccl_ep";
     changelog = "https://github.com/NVIDIA/nccl-extensions/blob/${finalAttrs.src.tag}/nccl_ep/docs/release/RELEASE_NOTES_v${lib.versions.majorMinor finalAttrs.version}.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ thefossguy ];
+    maintainers = with lib.maintainers; [
+      _81reap
+      thefossguy
+    ];
     inherit (nccl.meta) platforms badPlatforms;
   };
 })
