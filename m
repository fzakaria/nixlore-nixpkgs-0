From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] llvmPackages_git: 23.0.0-unstable-2026-07-12 -> 24.0.0-unstable-2026-07-19
Date: Mon, 03 Aug 2026 03:39:36 +0000
Message-ID: <548663.patch.f7db4f962dc4@nixpkgs.nixlore.dev>
In-Reply-To: <548663@nixpkgs.nixlore.dev>
References: <548663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548663/commits/f7db4f962dc4ec42ac517b045d08848ebad76c29
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 505ba675fe6d58b1b9c9d8e71bbbfb697def7806)
---
 pkgs/development/compilers/llvm/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 362400008a26..15d36c0e5f09 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -35,6 +35,11 @@ let
       };
       name = "23";
     };
+    "24.0.0-git".gitRelease = {
+      rev = "a64f7412551ae63a49dd8617f93ab89878288879";
+      rev-version = "24.0.0-unstable-2026-07-19";
+      sha256 = "sha256-51tlsUW4cObqyCGsrvzFoisNtN9S8Qk7iCDbg6/awVI=";
+    };
   }
   // llvmVersions;
 
