From: "Ruben de Schipper" <rubendeschipper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c2000-cgt: 22.6.1.LTS -> 25.11.0.LTS
Date: Tue, 07 Apr 2026 18:44:14 +0000
Message-ID: <507685.patch.40ff0f1e7411@nixpkgs.nixlore.dev>
In-Reply-To: <507685@nixpkgs.nixlore.dev>
References: <507685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507685/commits/40ff0f1e7411b6af4f8384bcabc8f6b873477036
X-GitHub-Login: teczito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://software-dl.ti.com/codegen/esd/cgt_public_sw/C2000/25.11.0.LTS/README.html
---
 pkgs/by-name/c2/c2000-cgt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/c2/c2000-cgt/package.nix b/pkgs/by-name/c2/c2000-cgt/package.nix
index d322b8d7a283..fa3fe50188b4 100644
--- a/pkgs/by-name/c2/c2000-cgt/package.nix
+++ b/pkgs/by-name/c2/c2000-cgt/package.nix
@@ -12,11 +12,11 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "c2000-cgt";
-  version = "22.6.1.LTS";
+  version = "25.11.0.LTS";
 
   src = fetchurl {
     url = "https://dr-download.ti.com/software-development/ide-configuration-compiler-or-debugger/MD-xqxJ05PLfM/${finalAttrs.version}/ti_cgt_c2000_${finalAttrs.version}_linux-x64_installer.bin";
-    hash = "sha256-h+exdlyD7Bj3LZTDVME8jHesInaUUUUmFiIKJR+rM9o=";
+    hash = "sha256-vkxV7/D3I4Uf7q3KBwdjEq9rn4DTPNMUm1NSuMYQEbM=";
   };
 
   dontUnpack = true;
