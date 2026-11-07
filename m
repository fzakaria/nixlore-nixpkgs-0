From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.rust-out-of-tree-module: 0-unstable-2025-11-12 -> 0-unstable-2026-10-27
Date: Sat, 07 Nov 2026 12:39:22 +0000
Message-ID: <584463.patch.6639479040ee@nixpkgs.nixlore.dev>
In-Reply-To: <584463@nixpkgs.nixlore.dev>
References: <584463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584463/commits/6639479040eeb917278e3b51b5d495af4f1dca5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rust-out-of-tree-module/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix b/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix
index 7b9f00fd6215..bd4c5b75237d 100644
--- a/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix
+++ b/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix
@@ -7,14 +7,14 @@
 }:
 kernel.stdenv.mkDerivation {
   pname = "rust-out-of-tree-module";
-  version = "0-unstable-2025-11-12";
+  version = "0-unstable-2026-10-27";
 
   src = fetchFromGitHub {
     owner = "Rust-for-linux";
     repo = "rust-out-of-tree-module";
 
-    rev = "00b5a8ee2bf53532d115004d7636b61a54f49802";
-    hash = "sha256-CZw4OZZVHMnN6eHHwLqbEJKhFd0iNa5bgyYArzLPHuI=";
+    rev = "a5ea28fa643afbd3b8b5a26e65fe676d7aa0efe3";
+    hash = "sha256-FAG4qtz1t0YOZWqjt0CFrkCohDFaLh/sk60r3owjqa4=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
