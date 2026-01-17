From: "moni-dz" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cryptodev: 1.14 -> 1.14-unstable-2025-11-04
Date: Sat, 17 Jan 2026 00:59:07 +0000
Message-ID: <480869.patch.3f5e35eb3da7@nixpkgs.nixlore.dev>
In-Reply-To: <480869@nixpkgs.nixlore.dev>
References: <480869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480869/commits/3f5e35eb3da785a3cd74f24a6fafb0133b77b83d
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix 6.18 kernel build
---
 pkgs/os-specific/linux/cryptodev/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/cryptodev/default.nix b/pkgs/os-specific/linux/cryptodev/default.nix
index 4fdf68a3451f..8be7e4f132b1 100644
--- a/pkgs/os-specific/linux/cryptodev/default.nix
+++ b/pkgs/os-specific/linux/cryptodev/default.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cryptodev-linux";
-  version = "1.14";
+  version = "1.14-unstable-2025-11-04";
 
   src = fetchFromGitHub {
     owner = "cryptodev-linux";
     repo = "cryptodev-linux";
-    rev = "cryptodev-linux-${finalAttrs.version}";
-    hash = "sha256-N7fGOMEWrb/gm1MDiJgq2QyTOni6n9w2H52baXmRA1g=";
+    rev = "08644db02d43478f802755903212f5ee506af73b";
+    hash = "sha256-tYTiyysofO23ApXQbnJF5muTTLv1kKu/nLggGv3ntr4=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
