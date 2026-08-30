From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 24.0.0-unstable-2026-07-26 -> 24.0.0-unstable-2026-08-23
Date: Sun, 30 Aug 2026 22:59:07 +0000
Message-ID: <558186.patch.049d041eed5e@nixpkgs.nixlore.dev>
In-Reply-To: <558186@nixpkgs.nixlore.dev>
References: <558186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558186/commits/049d041eed5ee9bd3eefa5d183619fb60dc05762
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7c927ea848a7f1f76a5a6057e7ac575c58b984b9)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index cdbfc8d0f048..9b8c7d67fb39 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -36,9 +36,9 @@ let
       name = "23";
     };
     "24.0.0-git".gitRelease = {
-      rev = "43a704b657423a0eead02e64911b413c4afca73f";
-      rev-version = "24.0.0-unstable-2026-07-26";
-      sha256 = "sha256-wXhYrz3g5F7iwVqgIVryfRtkQ+3lKIKRDd9D8X18dEE=";
+      rev = "80a1e2125c7ec7db402925d153c0dbd6041d3004";
+      rev-version = "24.0.0-unstable-2026-08-23";
+      sha256 = "sha256-xigQSJEPp/Xdhz9b8EzwVW7YrkxWviDmYCjtQC9JDdY=";
     };
   }
   // llvmVersions;
