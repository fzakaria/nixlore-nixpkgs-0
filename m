From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] llvmPackages_23: 23.1.0-rc1 -> 23.1.0-rc2
Date: Sun, 30 Aug 2026 23:01:28 +0000
Message-ID: <558187.patch.f308132bb491@nixpkgs.nixlore.dev>
In-Reply-To: <558187@nixpkgs.nixlore.dev>
References: <558187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558187/commits/f308132bb4914e9a3556a6014b43f4a1c067d320
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4747c0b25a5f7406b64bb528f4fc5719454d8a3c)
---
 pkgs/development/compilers/llvm/default.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index cdbfc8d0f048..421fe0cd35b2 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,14 +27,7 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
-    "23.1.0-rc1" = {
-      gitRelease = {
-        rev = "acdf320b78fcf075ddcf660b51cf18d5c0af755b";
-        rev-version = "23.1.0-rc1";
-        sha256 = "sha256-kSfy7IRgF/2HX5Fr3OS5LTXx7xm/iUx7tWb27e4wO+s=";
-      };
-      name = "23";
-    };
+    "23.1.0-rc2".officialRelease.sha256 = "sha256-K5bAtxqUvPPJ31VXeBuyXSI/wOjuzMZ7sOXDLZ45wps=";
     "24.0.0-git".gitRelease = {
       rev = "43a704b657423a0eead02e64911b413c4afca73f";
       rev-version = "24.0.0-unstable-2026-07-26";
