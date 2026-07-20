From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] llvmPackages_git: 23.0.0-unstable-2026-07-19 -> 24.0.0-unstable-2026-07-26
Date: Mon, 20 Jul 2026 06:08:56 +0000
Message-ID: <543715.patch.f0f02fcf8f62@nixpkgs.nixlore.dev>
In-Reply-To: <543715@nixpkgs.nixlore.dev>
References: <543715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543715/commits/f0f02fcf8f62a22c0e1afab54330693659e1a2d3
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 15cb8c066c31..cdbfc8d0f048 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -36,9 +36,9 @@ let
       name = "23";
     };
     "24.0.0-git".gitRelease = {
-      rev = "a64f7412551ae63a49dd8617f93ab89878288879";
-      rev-version = "24.0.0-unstable-2026-07-19";
-      sha256 = "sha256-51tlsUW4cObqyCGsrvzFoisNtN9S8Qk7iCDbg6/awVI=";
+      rev = "43a704b657423a0eead02e64911b413c4afca73f";
+      rev-version = "24.0.0-unstable-2026-07-26";
+      sha256 = "sha256-wXhYrz3g5F7iwVqgIVryfRtkQ+3lKIKRDd9D8X18dEE=";
     };
   }
   // llvmVersions;
