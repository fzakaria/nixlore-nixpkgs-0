From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 22.0.0-unstable-2025-10-19 -> 22.0.0-unstable-2025-10-27
Date: Tue, 28 Oct 2025 09:25:50 +0000
Message-ID: <456413.patch.5cef95b563ef@nixpkgs.nixlore.dev>
In-Reply-To: <456413@nixpkgs.nixlore.dev>
References: <456413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456413/commits/5cef95b563ef68263fcab30a59a278025bbb94a6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9725f4a01c49649efeec2f1e511b19e0c2b3c4f)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 98f4c046e147..bf95f9f3be72 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -34,9 +34,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.2".officialRelease.sha256 = "sha256-SgZdBL0ivfv6/4EqmPQ+I57qT2t6i/rqnm20+T1BsFY=";
     "22.0.0-git".gitRelease = {
-      rev = "6afccac4148253d4f9a90ad0a51cba0995f92fad";
-      rev-version = "22.0.0-unstable-2025-10-19";
-      sha256 = "sha256-mQBSRibRygpWIMjICzhza2U8xb/y9EM3SmtnNFfCWpY=";
+      rev = "aed12c33ade9ea48f1a596cd98fde958803a17a7";
+      rev-version = "22.0.0-unstable-2025-10-27";
+      sha256 = "sha256-RnY+2/t4cGdjzh5sSsUPxOZ7xo4oUu4MkGSyOFBsk1s=";
     };
   }
   // llvmVersions;
