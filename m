From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_git: 23.0.0-unstable-2026-04-19 -> 23.0.0-unstable-2026-05-03
Date: Mon, 04 May 2026 08:17:08 +0000
Message-ID: <516371.patch.0011713e78b0@nixpkgs.nixlore.dev>
In-Reply-To: <516371@nixpkgs.nixlore.dev>
References: <516371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516371/commits/0011713e78b0b3da27f41b5d080e768c4eed81ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0dc14b72b399da8b40ddbd66f7c98a736d0b559c)
---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index b85804a87d6a..3da5edf0b26f 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,9 +27,9 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.7".officialRelease.sha256 = "sha256-SaRJ7+iZMhhBdcUDuJpMAY4REQVhrvYMqI2aq3Kz08o=";
     "23.0.0-git".gitRelease = {
-      rev = "1b2ccf9c6c79d6e57ba6f0a4cf8a3bd1075edebb";
-      rev-version = "23.0.0-unstable-2026-04-19";
-      sha256 = "sha256-GLGH/FIwyEf48tRcEAnbs7SZceOexYbZH8hHA34hPIE=";
+      rev = "cd6119c00b461c36139f1f4a0ca1653a6ab2a32b";
+      rev-version = "23.0.0-unstable-2026-05-03";
+      sha256 = "sha256-sK6G7GFetfHpu2QcYWfEo/PEwQ0pKxKp63E87X8zjiw=";
     };
   }
   // llvmVersions;
