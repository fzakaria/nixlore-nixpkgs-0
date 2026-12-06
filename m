From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] libtorch-bin: libz -> zlib
Date: Sun, 06 Dec 2026 01:23:45 +0000
Message-ID: <598159.patch.5cb37ff856ee@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/5cb37ff856ee11269ffdb147cb13392d5e7124e5
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f42102e17503a7c280f9856ac94f185ca67ae80)
---
 pkgs/by-name/li/libtorch-bin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtorch-bin/package.nix b/pkgs/by-name/li/libtorch-bin/package.nix
index cc6d362619be..ac54b6eb455e 100644
--- a/pkgs/by-name/li/libtorch-bin/package.nix
+++ b/pkgs/by-name/li/libtorch-bin/package.nix
@@ -13,7 +13,7 @@
 
   cudaSupport ? config.cudaSupport,
   cudaPackages_13,
-  libz,
+  zlib,
 }:
 
 let
@@ -77,7 +77,7 @@ stdenv.mkDerivation {
           cudaPackages_13.libcurand
           cudaPackages_13.libcusolver
           cudaPackages_13.libcusparse
-          libz
+          zlib
         ]
       );
     in
