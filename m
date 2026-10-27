From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-nvidia-gpu-exporter: 1.15.1 -> 2.0.0
Date: Tue, 27 Oct 2026 03:18:16 +0000
Message-ID: <579500.patch.9088d47c0afa@nixpkgs.nixlore.dev>
In-Reply-To: <579500@nixpkgs.nixlore.dev>
References: <579500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579500/commits/9088d47c0afa6a8e1c88990f563a5cd8113b5510
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix b/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix
index 7288e7ed6c04..2dff1443e687 100644
--- a/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-nvidia-gpu-exporter/package.nix
@@ -8,7 +8,7 @@
 
 buildGo127Module (finalAttrs: {
   pname = "prometheus-nvidia-gpu-exporter";
-  version = "1.15.1";
+  version = "2.0.0";
 
   env.CGO_ENABLED = if stdenv.hostPlatform.isLinux then "1" else "0";
 
@@ -16,10 +16,10 @@ buildGo127Module (finalAttrs: {
     owner = "utkuozdemir";
     repo = "nvidia_gpu_exporter";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-75azonvsJ9fZSp9ht8ZUj4XmkmfsSRl2pp0jfBSEFiI=";
+    hash = "sha256-Qpzrrf7a6GH3AyrVHyl+Cizs1r6Nfxtptd8bqRlAE2c=";
   };
 
-  vendorHash = "sha256-9CPuhBDi8PnYyFYmW5XbutpRrA7ukPDiXCH4+94b9/o=";
+  vendorHash = "sha256-THFTSJPkBy8rAG2fF/ZAdzhiJ7CWtm7Z8ptNvL/Lq38=";
 
   nativeBuildInputs = lib.optional stdenv.hostPlatform.isLinux autoAddDriverRunpath;
 
