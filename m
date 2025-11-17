From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 22.0.0-unstable-2025-11-09 -> 22.0.0-unstable-2025-11-16
Date: Mon, 17 Nov 2025 06:00:22 +0000
Message-ID: <462482.patch.973d7ee4979b@nixpkgs.nixlore.dev>
In-Reply-To: <462482@nixpkgs.nixlore.dev>
References: <462482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462482/commits/973d7ee4979b849dc4e71b9cee429e68ebb97533
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 350554481e95..87a1f460923e 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,9 +27,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.2".officialRelease.sha256 = "sha256-SgZdBL0ivfv6/4EqmPQ+I57qT2t6i/rqnm20+T1BsFY=";
     "22.0.0-git".gitRelease = {
-      rev = "f734cebc396bfb0a3523d205071764f689432ab4";
-      rev-version = "22.0.0-unstable-2025-11-09";
-      sha256 = "sha256-YMLjygfO/r5wP/pI+XBfIGgpGo6c7HOl0IV8uJbDSFI=";
+      rev = "99630eb1bf752d93f31aae8f90bd3772a0566ad5";
+      rev-version = "22.0.0-unstable-2025-11-16";
+      sha256 = "sha256-jNxmoarX9ZMUpjJM8XFAC9dIguK5BZiDc1SNpQahYmw=";
     };
   }
   // llvmVersions;
