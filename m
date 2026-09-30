From: "Sirius902" <10891979+Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottles: add libxfixes to xorgDeps
Date: Wed, 30 Sep 2026 08:05:32 +0000
Message-ID: <568526.patch.e7c14561f106@nixpkgs.nixlore.dev>
In-Reply-To: <568526@nixpkgs.nixlore.dev>
References: <568526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568526/commits/e7c14561f1067e6f74cfc804106c88ad1c7696dd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes mouse warp in Proton-based runners.

(cherry picked from commit 0158ecfa910b3dbcc997a34582ffb212b4fb06f3)
---
 pkgs/by-name/bo/bottles/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index 914cc4beb877..4ef156ebf09f 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -37,6 +37,7 @@ let
             libxcursor
             libxdmcp
             libxext
+            libxfixes
             libxi
             libxinerama
             libxmu
