From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 22.0.0-unstable-2025-11-02 -> 22.0.0-unstable-2025-11-09
Date: Mon, 10 Nov 2025 05:04:24 +0000
Message-ID: <460255.patch.57716c350604@nixpkgs.nixlore.dev>
In-Reply-To: <460255@nixpkgs.nixlore.dev>
References: <460255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460255/commits/57716c35060497d50b440c3978e08fd925f44e39
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index c8cd6d4f48ac..350554481e95 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,9 +27,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.2".officialRelease.sha256 = "sha256-SgZdBL0ivfv6/4EqmPQ+I57qT2t6i/rqnm20+T1BsFY=";
     "22.0.0-git".gitRelease = {
-      rev = "492f82fa46065b3afcfed1a4dca9a029d7c5acf1";
-      rev-version = "22.0.0-unstable-2025-11-02";
-      sha256 = "sha256-N0OJrXy9vtEFrr6pxoEdPIdOUju6sIjKX1s6wtYZ/7c=";
+      rev = "f734cebc396bfb0a3523d205071764f689432ab4";
+      rev-version = "22.0.0-unstable-2025-11-09";
+      sha256 = "sha256-YMLjygfO/r5wP/pI+XBfIGgpGo6c7HOl0IV8uJbDSFI=";
     };
   }
   // llvmVersions;
