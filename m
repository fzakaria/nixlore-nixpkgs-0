From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] llvmPackages_23: 23.1.0-rc2 -> 23.1.0-rc3
Date: Sun, 30 Aug 2026 23:01:29 +0000
Message-ID: <558187.patch.23d68e3c2149@nixpkgs.nixlore.dev>
In-Reply-To: <558187@nixpkgs.nixlore.dev>
References: <558187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558187/commits/23d68e3c2149323c71fded2cbdc490d13e1dc78a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d69298faf382b2bf589f1ddc83f3f5d95bfd27b8)
---
 pkgs/development/compilers/llvm/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/default.nix b/pkgs/development/compilers/llvm/default.nix
index 421fe0cd35b2..96b34c3d571e 100644
--- a/pkgs/development/compilers/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/default.nix
@@ -27,7 +27,7 @@ let
     "20.1.8".officialRelease.sha256 = "sha256-ysyB/EYxi2qE9fD5x/F2zI4vjn8UDoo1Z9ukiIrjFGw=";
     "21.1.8".officialRelease.sha256 = "sha256-pgd8g9Yfvp7abjCCKSmIn1smAROjqtfZaJkaUkBSKW0=";
     "22.1.8".officialRelease.sha256 = "sha256-SF7wFuh4kXZTytpdgX7vUZItKtRobnVICm+ixze4iG0=";
-    "23.1.0-rc2".officialRelease.sha256 = "sha256-K5bAtxqUvPPJ31VXeBuyXSI/wOjuzMZ7sOXDLZ45wps=";
+    "23.1.0-rc3".officialRelease.sha256 = "sha256-1RKrqVRurw7BQWhJNmSsCPgv7Lo2BkTZJTHqnGvD3k0=";
     "24.0.0-git".gitRelease = {
       rev = "43a704b657423a0eead02e64911b413c4afca73f";
       rev-version = "24.0.0-unstable-2026-07-26";
