From: "Kevin Rudde" <k.rudde@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospace: 0.19.2-Beta -> 0.20.0-Beta
Date: Tue, 25 Nov 2025 07:21:19 +0000
Message-ID: <464830.patch.ce3c339159bb@nixpkgs.nixlore.dev>
In-Reply-To: <464830@nixpkgs.nixlore.dev>
References: <464830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464830/commits/ce3c339159bb7ebcdf2500437170d2c7ca5a0af8
X-GitHub-Login: kevinrudde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerospace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index dfedcbf3dea0..94174a79570d 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -9,7 +9,7 @@
 
 let
   appName = "AeroSpace.app";
-  version = "0.19.2-Beta";
+  version = "0.20.0-Beta";
 in
 stdenv.mkDerivation {
   pname = "aerospace";
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${version}/AeroSpace-v${version}.zip";
-    sha256 = "sha256-6RyGw84GhGwULzN0ObjsB3nzRu1HYQS/qoCvzVWOYWQ=";
+    sha256 = "sha256-bPcVgTPvskit0/LeqmWoOOnlwwyzPoa48P8Vooaqlig=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
