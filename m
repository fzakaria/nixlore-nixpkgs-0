From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waveterm: 0.11.3 -> 0.11.4
Date: Thu, 21 Aug 2025 08:54:32 +0000
Message-ID: <435520.patch.6fddf704e584@nixpkgs.nixlore.dev>
In-Reply-To: <435520@nixpkgs.nixlore.dev>
References: <435520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435520/commits/6fddf704e5849e1a5cb20d3564f98b56a484ea24
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waveterm/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index 9cdc708575b4..ee75257d7070 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -31,7 +31,7 @@
 let
   selectSystem = attrs: attrs.${stdenv.hostPlatform.system};
   pname = "waveterm";
-  version = "0.11.3";
+  version = "0.11.4";
 
   passthru.updateScript = ./update.sh;
 
@@ -62,8 +62,8 @@ let
       fetchurl {
         url = "https://github.com/wavetermdev/waveterm/releases/download/v${version}/waveterm-linux-${arch}-${version}.deb";
         hash = selectSystem {
-          x86_64-linux = "sha256-pcYJHj8Jt5RazHZNAgXuSL6mu0MnUVqM9lmAUVJvGfg=";
-          aarch64-linux = "sha256-HAnlEHhbl15W/ynRWTG7TLtGkC7EPPpJzWQfMK52loA=";
+          x86_64-linux = "sha256-WiYVi7n/dVvxpLoyipG/ZJ3qtxFqg7cGZA49CtvaFrg=";
+          aarch64-linux = "sha256-GgFzTupsdAPtRbHxAhaB1NLCLRh/zpnXkdB2aXu/Oa8=";
         };
       };
 
@@ -136,8 +136,8 @@ let
       fetchurl {
         url = "https://github.com/wavetermdev/waveterm/releases/download/v${version}/Wave-darwin-${arch}-${version}.zip";
         hash = selectSystem {
-          x86_64-darwin = "sha256-KmH5az2p2dRC1UCXCt7SBVfomj6dDaAtevIai1YIYO0=";
-          aarch64-darwin = "sha256-SdZY5MPi+oP3+ywW3BASMzYr16QiYS3MXyPs9jCqD+Y=";
+          x86_64-darwin = "sha256-8E48ZJJiOC8dGnfk9P39ztlS1Pz2zkSsa1HvhYhZy9o=";
+          aarch64-darwin = "sha256-QWraUvFseJ7Om3nXwRn20bHtjbGsf1UtvEW+QMT1wFI=";
         };
       };
 
