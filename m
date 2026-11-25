From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] llvmPackages_23: 23.1.5 -> 23.1.6
Date: Wed, 25 Nov 2026 06:29:19 +0000
Message-ID: <592855.patch.2b2f18de42ec@nixpkgs.nixlore.dev>
In-Reply-To: <592855@nixpkgs.nixlore.dev>
References: <592855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592855/commits/2b2f18de42ec6e3cd72d457dc58fd9e0d966cedf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fd158538fe058322b6c039b7f7be29c082568c6c)
---
 pkgs/development/compilers/llvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index d79c4991ea83..73cd54084f46 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,7 +27,7 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
-    "23.1.5".officialRelease.sha256 = "sha256-CeCwHrT0xHr4aL+X57yYAETIkcZIoNRFXj/gF0Qkpc8=";
+    "23.1.6".officialRelease.sha256 = "sha256-zhZdCo2xbt9G9wKTsLsjDZcdA+zn+fi9ygd0hkNe3Rc=";
     "24.0.0-git".gitRelease = {
       rev = "11a323dd8996abe17bee6ca085f7e44e9d318e9c";
       rev-version = "24.0.0-unstable-2026-11-08";
