From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 23.0.0-unstable-2026-02-15 -> 23.0.0-unstable-2026-02-23
Date: Wed, 25 Feb 2026 10:27:54 +0000
Message-ID: <493983.patch.5f98ebf9fb97@nixpkgs.nixlore.dev>
In-Reply-To: <493983@nixpkgs.nixlore.dev>
References: <493983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493983/commits/5f98ebf9fb9766a1163851f1f193e7f10a21b0fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 711f40ddd7bc735410acd7e325548706a09a09b8)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index f0aa878ec591..cab990f63433 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,9 +27,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.7".officialRelease.sha256 = "sha256-SaRJ7+iZMhhBdcUDuJpMAY4REQVhrvYMqI2aq3Kz08o=";
     "23.0.0-git".gitRelease = {
-      rev = "23374f95ed1362cfcabcb1a1a95bc81fc58b70b9";
-      rev-version = "23.0.0-unstable-2026-02-15";
-      sha256 = "sha256-CbB+5bFRwbz/k7USBD+h3d0FFGMt58lW7lG3tyeEEyQ=";
+      rev = "610b40706ff74d2e7785937ed03baa364652dc61";
+      rev-version = "23.0.0-unstable-2026-02-23";
+      sha256 = "sha256-0ap9AFwouOuhVqeRzLaS7mYkBBCGFIakNbgv/VVrRns=";
     };
   }
   // llvmVersions;
