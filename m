From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_23: 23.1.5 -> 23.1.6
Date: Wed, 18 Nov 2026 00:40:23 +0000
Message-ID: <589703.patch.3b5d5484d0bb@nixpkgs.nixlore.dev>
In-Reply-To: <589703@nixpkgs.nixlore.dev>
References: <589703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589703/commits/3b5d5484d0bb414d78107f85cb32ea8b3a9b4dd7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fd158538fe058322b6c039b7f7be29c082568c6c)
---
 pkgs/development/compilers/llvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index bdedaf40f5a1..106a31c88260 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,7 +27,7 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
-    "23.1.5".officialRelease.sha256 = "sha256-CeCwHrT0xHr4aL+X57yYAETIkcZIoNRFXj/gF0Qkpc8=";
+    "23.1.6".officialRelease.sha256 = "sha256-zhZdCo2xbt9G9wKTsLsjDZcdA+zn+fi9ygd0hkNe3Rc=";
     "24.0.0-git".gitRelease = {
       rev = "60e80af877a7e9683eeea5e05f332767a76c0321";
       rev-version = "24.0.0-unstable-2026-10-25";
