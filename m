From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] suitesparse-graphblas: 10.5.2 -> 10.5.3
Date: Mon, 16 Nov 2026 22:31:07 +0000
Message-ID: <589210.patch.b75ac223c52f@nixpkgs.nixlore.dev>
In-Reply-To: <589210@nixpkgs.nixlore.dev>
References: <589210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589210/commits/b75ac223c52f888812fc263d7f030e0c99535ead
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/suitesparse-graphblas/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/suitesparse-graphblas/package.nix b/pkgs/by-name/su/suitesparse-graphblas/package.nix
index 5a6464efe20f..b4e6bb8fedfb 100644
--- a/pkgs/by-name/su/suitesparse-graphblas/package.nix
+++ b/pkgs/by-name/su/suitesparse-graphblas/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "suitesparse-graphblas";
-  version = "10.5.2";
+  version = "10.5.3";
 
   outputs = [
     "out"
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "DrTimothyAldenDavis";
     repo = "GraphBLAS";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-DHXIFD2q0jB2CZhSn2aN1gtCAbZ665Ar9ZcXn3EMwM0=";
+    hash = "sha256-s59DgzCCCfuBpiyW1MuHYdjLvdEj8AQfPrdz6LxeCKc=";
   };
 
   nativeBuildInputs = [
