From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-sbx: 0.54.0 -> 0.55.0
Date: Wed, 02 Dec 2026 20:19:00 +0000
Message-ID: <596789.patch.ec023fae41ed@nixpkgs.nixlore.dev>
In-Reply-To: <596789@nixpkgs.nixlore.dev>
References: <596789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596789/commits/ec023fae41ed80c220a51bc90609a598851a896f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 29ac4be36bed12456bfd8a7112fe86978eb4ac3d)
---
 pkgs/by-name/do/docker-sbx/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
index a5bcacfae467..58fb5ca745e8 100644
--- a/pkgs/by-name/do/docker-sbx/package.nix
+++ b/pkgs/by-name/do/docker-sbx/package.nix
@@ -15,9 +15,9 @@
 }:
 let
   hashes = {
-    "x86_64-linux" = "sha256-7e0pAXEhqFfJjUqRytWT9qngD0AQ6DBnm9OF9KXtuk0=";
-    "aarch64-linux" = "sha256-QEmDQf1rf2fY9v9LGhfHP1FoEfxhhKO9VU+bNEKpERU=";
-    "aarch64-darwin" = "sha256-6REkFdiUXC2tLLLuJp4a0un+029kZcMEa6xibIpSScQ=";
+    "x86_64-linux" = "sha256-grpQDg2hwTm87wd/FqMYQOBLGaDinjLeULD8jlX87AQ=";
+    "aarch64-linux" = "sha256-rBBflGJWvJzzrjIZYsQD4SCuPRhARo1QTybVIpYc0a4=";
+    "aarch64-darwin" = "sha256-NvuCC3Mq7S0cRi4+G4SAxhogV56m7KYs1k1x64sEcvY=";
   };
   platformName = {
     "x86_64-linux" = "linux-amd64";
@@ -27,7 +27,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "docker-sbx";
-  version = "0.54.0";
+  version = "0.55.0";
   src =
     let
       throwPlat = throw "Unsupported platform ${stdenvNoCC.hostPlatform.system}";
