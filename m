From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] llvmPackages_git: 22.0.0-unstable-2025-11-23 -> 22.0.0-unstable-2025-11-30
Date: Mon, 29 Dec 2025 15:53:52 +0000
Message-ID: <475081.patch.b60c2a2afefa@nixpkgs.nixlore.dev>
In-Reply-To: <475081@nixpkgs.nixlore.dev>
References: <475081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475081/commits/b60c2a2afefa2180f411661d38f7aa6b099f82d0
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b0e799a82c125e5b719caeaf63c3719c009c5a79)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index b668ab118468..e5aa1e7d81e5 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -34,9 +34,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.2".officialRelease.sha256 = "sha256-SgZdBL0ivfv6/4EqmPQ+I57qT2t6i/rqnm20+T1BsFY=";
     "22.0.0-git".gitRelease = {
-      rev = "25c2cc4b98092e8dccc8ff46162bea65e9a63bbc";
-      rev-version = "22.0.0-unstable-2025-11-23";
-      sha256 = "sha256-9JbcykED9RyeXTjfuyHnLxexw98wO5huapt7veWa5A0=";
+      rev = "81c5d468cf00d6e41112fba6c89d6c40013bcbda";
+      rev-version = "22.0.0-unstable-2025-11-30";
+      sha256 = "sha256-aZdPGmj+02pQPjvIlJyn9DEKCiIHjLaethxRUa2MWHE=";
     };
   }
   // llvmVersions;
