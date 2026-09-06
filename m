From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsCuda.suitesparse: fix build
Date: Sun, 06 Sep 2026 04:30:16 +0000
Message-ID: <560414.patch.94ae41e997ca@nixpkgs.nixlore.dev>
In-Reply-To: <560414@nixpkgs.nixlore.dev>
References: <560414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560414/commits/94ae41e997caf069e00a05d091c45ba573df0c29
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/suitesparse/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/suitesparse/package.nix b/pkgs/by-name/su/suitesparse/package.nix
index 8837310bc17d..e36578aeb95e 100644
--- a/pkgs/by-name/su/suitesparse/package.nix
+++ b/pkgs/by-name/su/suitesparse/package.nix
@@ -69,6 +69,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       cudaPackages.cuda_cudart
       cudaPackages.cccl
       cudaPackages.libcublas
+      cudaPackages.cuda_nvrtc
     ];
 
   preConfigure = ''
