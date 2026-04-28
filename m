From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/42] cudaPackages.libcusparse_lt: update changelog
Date: Tue, 28 Apr 2026 22:00:59 +0000
Message-ID: <514568.patch.6e221a0b974a@nixpkgs.nixlore.dev>
In-Reply-To: <514568@nixpkgs.nixlore.dev>
References: <514568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514568/commits/6e221a0b974aa545f2e88feac42b617c302e3361
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/packages/libcusparse_lt.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/packages/libcusparse_lt.nix b/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
index 9b326baaa96a..0cce6fbd8dde 100644
--- a/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
+++ b/pkgs/development/cuda-modules/packages/libcusparse_lt.nix
@@ -30,7 +30,7 @@ buildRedist (finalAttrs: {
       least one operand is a structured sparse matrix with 50% sparsity ratio.
     '';
     homepage = "https://developer.nvidia.com/cusparselt-downloads";
-    changelog = "https://docs.nvidia.com/cuda/cublasmp/release_notes";
+    changelog = "https://docs.nvidia.com/cuda/cublasmp/release_notes/";
 
     maintainers = [ lib.maintainers.sepiabrown ];
     license = _cuda.lib.licenses.cusparse_lt;
