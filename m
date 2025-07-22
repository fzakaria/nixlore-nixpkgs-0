From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] necesse-server: 0.33.0-19201409 -> 0.33.0-19217581
Date: Tue, 22 Jul 2025 01:45:40 +0000
Message-ID: <427290.patch.dbd07f6dbcb6@nixpkgs.nixlore.dev>
In-Reply-To: <427290@nixpkgs.nixlore.dev>
References: <427290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427290/commits/dbd07f6dbcb6202289b829570d010f774705ce26
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/necesse-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/necesse-server/package.nix b/pkgs/by-name/ne/necesse-server/package.nix
index 737582298805..8970b8c818b5 100644
--- a/pkgs/by-name/ne/necesse-server/package.nix
+++ b/pkgs/by-name/ne/necesse-server/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "0.33.0-19201409";
+  version = "0.33.0-19217581";
   urlVersion = lib.replaceStrings [ "." ] [ "-" ] version;
 
 in
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation {
 
   src = fetchzip {
     url = "https://necessegame.com/content/server/${urlVersion}/necesse-server-linux64-${urlVersion}.zip";
-    hash = "sha256-VpBWQ/Sl6uCRyR2WQYkZcIcSX89+AshHdRCqbKneqvM=";
+    hash = "sha256-o8FZSUGUPYXbfmgXO0ljwSuMrgDHiwXBuCfq2gaXa7E=";
   };
 
   # removing packaged jre since we use our own
