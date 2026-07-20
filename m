From: "timothy" <git@timothyklim.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_22: 22.1.5 -> 22.1.8
Date: Mon, 20 Jul 2026 01:54:19 +0000
Message-ID: <543670.patch.a650d5526e77@nixpkgs.nixlore.dev>
In-Reply-To: <543670@nixpkgs.nixlore.dev>
References: <543670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543670/commits/a650d5526e772b954ffe90abfaa4d9adcf1d9b6a
X-GitHub-Login: timothyklim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: patch differs from master
Signed-off-by: timothy <git@timothyklim.com>
---
 pkgs/development/compilers/llvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 28742b65cd72..7e0eb2cb2c21 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -26,7 +26,7 @@ let
     "19.1.7".officialRelease.sha256 = "sha256-cZAB5vZjeTsXt9QHbP5xluWNQnAHByHtHnAhVDV0E6I=";
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
-    "22.1.5".officialRelease.sha256 = "sha256-eunfMOH+HVpefZJ+CG7hXDoM+pi6iYvHpD3DoSAsjoE=";
+    "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
     "23.0.0-git".gitRelease = {
       rev = "7d24dfa5f29e1794e452aadaa27f994f15568763";
       rev-version = "23.0.0-unstable-2026-07-12";
