From: "aln730" <arnavgawas707@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onnxruntime: add cuda_nvrtc to buildInputs for CUDA
Date: Sun, 28 Jun 2026 09:36:43 +0000
Message-ID: <536242.patch.c902e76259b7@nixpkgs.nixlore.dev>
In-Reply-To: <536242@nixpkgs.nixlore.dev>
References: <536242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536242/commits/c902e76259b7bdc9ad1e51b14ff9e9ed3a4f40cb
X-GitHub-Login: aln730
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 7ec342370d9a..a4c58ab3a1bd 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -219,6 +219,7 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       cudnn # cudnn.h
       cudnn-frontend
       cuda_cudart
+      cuda_nvrtc
     ]
     ++ lib.optionals ncclSupport [ nccl ]
   )
