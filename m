From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cudaPackages.cccl: add _81reap as maintainer
Date: Thu, 12 Nov 2026 23:22:36 +0000
Message-ID: <587421.patch.a5b0696e317d@nixpkgs.nixlore.dev>
In-Reply-To: <587421@nixpkgs.nixlore.dev>
References: <587421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587421/commits/a5b0696e317d76450bedcd1a0f648cdb4add9ede
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/cccl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/cuda-modules/packages/cccl/package.nix b/pkgs/development/cuda-modules/packages/cccl/package.nix
index b9d403e08841..a6a36860ba84 100644
--- a/pkgs/development/cuda-modules/packages/cccl/package.nix
+++ b/pkgs/development/cuda-modules/packages/cccl/package.nix
@@ -88,6 +88,7 @@ backendStdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
     ];
     maintainers = with lib.maintainers; [
+      _81reap
       GaetanLepage
       connorbaker
     ];
