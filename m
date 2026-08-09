From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nccl4py: fix typo
Date: Sun, 09 Aug 2026 12:02:19 +0000
Message-ID: <550758.patch.ecf0b1f59830@nixpkgs.nixlore.dev>
In-Reply-To: <550758@nixpkgs.nixlore.dev>
References: <550758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550758/commits/ecf0b1f5983037fca0359732e59ba8b548a95b78
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nccl4py/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nccl4py/default.nix b/pkgs/development/python-modules/nccl4py/default.nix
index 71cc99deb231..724840ca641b 100644
--- a/pkgs/development/python-modules/nccl4py/default.nix
+++ b/pkgs/development/python-modules/nccl4py/default.nix
@@ -82,7 +82,7 @@ buildPythonPackage (finalAttrs: {
     # Since `cudaPackages.nccl-ep` is used as a byte string, it gets
     # compressed and no dependency is created. Disable string
     # compression for Nix to correctly detect the dependency.
-    NIX_CLFAGS_COMPILE = "-DCYTHON_COMPRESS_STRINGS=0";
+    NIX_CFLAGS_COMPILE = "-DCYTHON_COMPRESS_STRINGS=0";
   };
 
   buildInputs =
