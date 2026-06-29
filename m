From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cpuinfo: 0-unstable-2026-05-18 -> 0-unstable-2026-12-04
Date: Mon, 29 Jun 2026 04:35:41 +0000
Message-ID: <536531.patch.99ccc81c635d@nixpkgs.nixlore.dev>
In-Reply-To: <536531@nixpkgs.nixlore.dev>
References: <536531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536531/commits/99ccc81c635df0ef643ea4f3cf98060878067780
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpuinfo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cp/cpuinfo/package.nix b/pkgs/by-name/cp/cpuinfo/package.nix
index 033b986c76bb..83146cf9b296 100644
--- a/pkgs/by-name/cp/cpuinfo/package.nix
+++ b/pkgs/by-name/cp/cpuinfo/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cpuinfo";
-  version = "0-unstable-2026-05-18";
+  version = "0-unstable-2026-12-04";
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "cpuinfo";
-    rev = "ea6b9f1bb6e1001d8b21574d5bc78ddef62e499d";
-    hash = "sha256-/QsOjDik0TnH3FnK7LOwsJkvX+O+2DRFX4eF3MxD3fc=";
+    rev = "0d9e8c783663a96e299a6d9ee5ae5bb5ed96e07a";
+    hash = "sha256-8548kIFKmuNag/hFMhvKM/cT8aV2DmaINgZwjmg3Nyg=";
   };
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ pawelchcki ];
     cmakeConfigModules = [ "cpuinfo" ];
     pkgConfigModules = [ "libcpuinfo" ];
-    # https://github.com/pytorch/cpuinfo/blob/ea6b9f1bb6e1001d8b21574d5bc78ddef62e499d/CMakeLists.txt#L98
+    # https://github.com/pytorch/cpuinfo/blob/0d9e8c783663a96e299a6d9ee5ae5bb5ed96e07a/CMakeLists.txt#L98
     platforms = lib.platforms.x86 ++ lib.platforms.aarch ++ lib.platforms.riscv;
   };
 })
