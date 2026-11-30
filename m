From: "Tristan Ross" <rosscomputerguy@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llvmPackages_git: 24.0.0-unstable-2026-11-22 -> 24.0.0-unstable-2026-11-29
Date: Mon, 30 Nov 2026 06:11:25 +0000
Message-ID: <595403.patch.3236100147ea@nixpkgs.nixlore.dev>
In-Reply-To: <595403@nixpkgs.nixlore.dev>
References: <595403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595403/commits/3236100147eaa353b3f0282c9c22933be55857eb
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index c19a3e558b64..9b3d23209580 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -29,9 +29,9 @@ let
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.1.5".officialRelease.sha256 = "sha256-CeCwHrT0xHr4aL+X57yYAETIkcZIoNRFXj/gF0Qkpc8=";
     "24.0.0-git".gitRelease = {
-      rev = "90d1fabfcc3f99cb5438c260bafdfd5d4214c493";
-      rev-version = "24.0.0-unstable-2026-11-22";
-      sha256 = "sha256-9+aYO1Az9kjKBxpjcSDDTtICWR3jTAy9Y+kQi96DX2A=";
+      rev = "f7fe6f1a86f3ad5e773a22e301b844ac08938c83";
+      rev-version = "24.0.0-unstable-2026-11-29";
+      sha256 = "sha256-wF2fY6PCgLBEQZt4gjGhtvc2X6nQR77TOIPdpgUwDf0=";
     };
   }
   // llvmVersions;
