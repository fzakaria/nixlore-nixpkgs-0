From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blockbench: 5.2.2 -> 5.2.4
Date: Sun, 29 Nov 2026 02:49:47 +0000
Message-ID: <594852.patch.8bdbdcd8e277@nixpkgs.nixlore.dev>
In-Reply-To: <594852@nixpkgs.nixlore.dev>
References: <594852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594852/commits/8bdbdcd8e277ebfb158a992e12bc2cdb30e9c23d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blockbench/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blockbench/package.nix b/pkgs/by-name/bl/blockbench/package.nix
index 23c7ee8b692c..dd51f4ce3803 100644
--- a/pkgs/by-name/bl/blockbench/package.nix
+++ b/pkgs/by-name/bl/blockbench/package.nix
@@ -12,13 +12,13 @@
 
 buildNpmPackage rec {
   pname = "blockbench";
-  version = "5.2.2";
+  version = "5.2.4";
 
   src = fetchFromGitHub {
     owner = "JannisX11";
     repo = "blockbench";
     tag = "v${version}";
-    hash = "sha256-Vm3n2IgAbmbRNC/RZhgf+XNffgQzPCyumrCQlOCltYw=";
+    hash = "sha256-xJJ/eCwWboFOhZFNcY+j9jRk3MSwJx2ERid/V123Uuw=";
   };
 
   patches = [
@@ -36,7 +36,7 @@ buildNpmPackage rec {
     copyDesktopItems
   ];
 
-  npmDepsHash = "sha256-92dswMIbCDixBYqruWsZAveewkKlyhdNhCvo5Gt/DNc=";
+  npmDepsHash = "sha256-12+7esM6NpwF+OW94T7/kWvxzUQwFhDAH6pVu0f3+Jw=";
   makeCacheWritable = true;
 
   env.ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
