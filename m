From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/42] libtorch-bin: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:44 +0000
Message-ID: <597089.patch.6f42102e1750@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/6f42102e17503a7c280f9856ac94f185ca67ae80
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
