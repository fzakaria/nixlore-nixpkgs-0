From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 23.0.0-unstable-2026-05-03 -> 23.0.0-unstable-2026-05-10
Date: Mon, 11 May 2026 14:36:29 +0000
Message-ID: <519045.patch.e1e3a6eecbf6@nixpkgs.nixlore.dev>
In-Reply-To: <519045@nixpkgs.nixlore.dev>
References: <519045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519045/commits/e1e3a6eecbf6775ef18041f48ffa3490999173e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7073f2042e0ab761897c4dd127cb739e17f81763)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 3da5edf0b26f..fdb129a5304b 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,9 +27,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.7".officialRelease.sha256 = "sha256-SaRJ7+iZMhhBdcUDuJpMAY4REQVhrvYMqI2aq3Kz08o=";
     "23.0.0-git".gitRelease = {
-      rev = "cd6119c00b461c36139f1f4a0ca1653a6ab2a32b";
-      rev-version = "23.0.0-unstable-2026-05-03";
-      sha256 = "sha256-sK6G7GFetfHpu2QcYWfEo/PEwQ0pKxKp63E87X8zjiw=";
+      rev = "084a5acf5a076aa32c04cbcdca25c27fc75d8e6d";
+      rev-version = "23.0.0-unstable-2026-05-10";
+      sha256 = "sha256-xSyanVzsHokSrxhixUW3ovREeojTX7pedlBoaFpbtXQ=";
     };
   }
   // llvmVersions;
