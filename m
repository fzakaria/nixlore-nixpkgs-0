From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odin: update llvmPackages_18 -> llvmPackages
Date: Tue, 14 Jul 2026 20:15:50 +0000
Message-ID: <541928.patch.d458d7d378ee@nixpkgs.nixlore.dev>
In-Reply-To: <541928@nixpkgs.nixlore.dev>
References: <541928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541928/commits/d458d7d378ee2f6452a0c8cd6e16a7f11fa408b7
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odin/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
index 2c4dc1838814..36d30594cbbc 100644
--- a/pkgs/by-name/od/odin/package.nix
+++ b/pkgs/by-name/od/odin/package.nix
@@ -1,14 +1,13 @@
 {
   lib,
-  llvmPackages_18,
   fetchFromGitHub,
   makeBinaryWrapper,
   which,
   nix-update-script,
+  llvmPackages,
 }:
 
 let
-  llvmPackages = llvmPackages_18;
   inherit (llvmPackages) stdenv;
 in
 stdenv.mkDerivation (finalAttrs: {
