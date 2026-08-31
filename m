From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] llvmPackages_git: 24.0.0-unstable-2026-08-23 -> 24.0.0-unstable-2026-08-30
Date: Mon, 31 Aug 2026 04:08:56 +0000
Message-ID: <558234.patch.8f88f1812303@nixpkgs.nixlore.dev>
In-Reply-To: <558234@nixpkgs.nixlore.dev>
References: <558234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558234/commits/8f88f1812303c03ab5bb36660c3e573b6c4e2907
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index f3dab299efa8..4061216f3cb7 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.0".officialRelease.sha256 = "sha256-Astfi1UDDcydyws3Q1sELqho/PxiNN/tvCtmCGj5FoE=";
     "24.0.0-git".gitRelease = {
-      rev = "80a1e2125c7ec7db402925d153c0dbd6041d3004";
-      rev-version = "24.0.0-unstable-2026-08-23";
-      sha256 = "sha256-xigQSJEPp/Xdhz9b8EzwVW7YrkxWviDmYCjtQC9JDdY=";
+      rev = "b37a8a70cc98915d157cac2f049e9f46d6da8fe5";
+      rev-version = "24.0.0-unstable-2026-08-30";
+      sha256 = "sha256-V5CD9L9ParldV8cnxPX2HuFNv1tpL4EZy1pAqK82BL4=";
     };
   }
   // llvmVersions;
