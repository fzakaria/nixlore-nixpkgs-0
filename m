From: =?utf-8?q?W=C3=B6lfchen?= <w-lfchen@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obsidian: 1.13.6 -> 1.13.7
Date: Tue, 08 Sep 2026 13:27:31 +0000
Message-ID: <561262.patch.3f0eb4fc9c54@nixpkgs.nixlore.dev>
In-Reply-To: <561262@nixpkgs.nixlore.dev>
References: <561262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561262/commits/3f0eb4fc9c54c098a4e925d6a3a5220bc0b7e706
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6afb62796e44fd12efe9982888763842f395a0e)
---
 pkgs/by-name/ob/obsidian/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
index 7e83ee75eede..1cda54a6340f 100644
--- a/pkgs/by-name/ob/obsidian/package.nix
+++ b/pkgs/by-name/ob/obsidian/package.nix
@@ -14,7 +14,7 @@
 }:
 let
   pname = "obsidian";
-  version = "1.13.6";
+  version = "1.13.7";
   appname = "Obsidian";
   meta = {
     description = "Powerful knowledge base that works on top of a local folder of plain text Markdown files";
@@ -41,17 +41,17 @@ let
   srcs = rec {
     x86_64-linux = fetchurl {
       url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/obsidian-${version}.tar.gz";
-      hash = "sha256-MlyzgcZJumK0R1YntBbcOSnckT2Dnku6dmMHhj9j+KU=";
+      hash = "sha256-08vjdcv6QCTbGRC5gZFkn0E0xcSK7l5gtudxOYfc2yg=";
     };
 
     aarch64-linux = fetchurl {
       url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/obsidian-${version}-arm64.tar.gz";
-      hash = "sha256-lv8+WkhDHSAzPDaYZtyrKjHd5Wat745/YFnmxOo6yyE=";
+      hash = "sha256-mKrDTR8TKjXPUG/D+hltWV3N7v3r1EsMxfqqehohDeI=";
     };
 
     x86_64-darwin = fetchurl {
       url = "https://github.com/obsidianmd/obsidian-releases/releases/download/v${version}/Obsidian-${version}.dmg";
-      hash = "sha256-i7ddFVPhG0pkCUfZzKchGoQrcDpbfVtojWiSAVXCT3Q=";
+      hash = "sha256-BdqlT14aRFj3XaKfj6qhfo43rhaZhDJTf2dMYm25m84=";
     };
 
     aarch64-darwin = x86_64-darwin;
