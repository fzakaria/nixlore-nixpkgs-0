From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 22.0.0-unstable-2025-11-16 -> 22.0.0-unstable-2025-11-23
Date: Mon, 24 Nov 2025 09:51:50 +0000
Message-ID: <464518.patch.445bafaa370b@nixpkgs.nixlore.dev>
In-Reply-To: <464518@nixpkgs.nixlore.dev>
References: <464518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464518/commits/445bafaa370bde082a752a080a4fcd55e4df9182
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cb8b3c7d97dce78d6f0cd90c6278be3ba7ad2170)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 35e94f2b4fbf..b668ab118468 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -34,9 +34,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.2".officialRelease.sha256 = "sha256-SgZdBL0ivfv6/4EqmPQ+I57qT2t6i/rqnm20+T1BsFY=";
     "22.0.0-git".gitRelease = {
-      rev = "99630eb1bf752d93f31aae8f90bd3772a0566ad5";
-      rev-version = "22.0.0-unstable-2025-11-16";
-      sha256 = "sha256-jNxmoarX9ZMUpjJM8XFAC9dIguK5BZiDc1SNpQahYmw=";
+      rev = "25c2cc4b98092e8dccc8ff46162bea65e9a63bbc";
+      rev-version = "22.0.0-unstable-2025-11-23";
+      sha256 = "sha256-9JbcykED9RyeXTjfuyHnLxexw98wO5huapt7veWa5A0=";
     };
   }
   // llvmVersions;
