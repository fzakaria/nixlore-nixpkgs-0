From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 22.0.0-unstable-2025-10-27 -> 22.0.0-unstable-2025-11-02
Date: Mon, 03 Nov 2025 07:12:25 +0000
Message-ID: <458011.patch.738c67d94a7c@nixpkgs.nixlore.dev>
In-Reply-To: <458011@nixpkgs.nixlore.dev>
References: <458011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458011/commits/738c67d94a7ce68a2c8ec3071db934723ddbfaa8
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index bb986c4c3da9..c8cd6d4f48ac 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,9 +27,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.2".officialRelease.sha256 = "sha256-SgZdBL0ivfv6/4EqmPQ+I57qT2t6i/rqnm20+T1BsFY=";
     "22.0.0-git".gitRelease = {
-      rev = "aed12c33ade9ea48f1a596cd98fde958803a17a7";
-      rev-version = "22.0.0-unstable-2025-10-27";
-      sha256 = "sha256-RnY+2/t4cGdjzh5sSsUPxOZ7xo4oUu4MkGSyOFBsk1s=";
+      rev = "492f82fa46065b3afcfed1a4dca9a029d7c5acf1";
+      rev-version = "22.0.0-unstable-2025-11-02";
+      sha256 = "sha256-N0OJrXy9vtEFrr6pxoEdPIdOUju6sIjKX1s6wtYZ/7c=";
     };
   }
   // llvmVersions;
