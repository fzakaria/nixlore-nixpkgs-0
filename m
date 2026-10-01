From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcaselector: 2.8 -> 2.9
Date: Thu, 01 Oct 2026 20:27:50 +0000
Message-ID: <569164.patch.66279fc2d6d6@nixpkgs.nixlore.dev>
In-Reply-To: <569164@nixpkgs.nixlore.dev>
References: <569164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569164/commits/66279fc2d6d6a0c94d99f8aec557d88b916d25f3
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Querz/mcaselector/releases/tag/2.9

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/mc/mcaselector/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcaselector/package.nix b/pkgs/by-name/mc/mcaselector/package.nix
index 81ca0abfa0f9..2c50377c7ceb 100644
--- a/pkgs/by-name/mc/mcaselector/package.nix
+++ b/pkgs/by-name/mc/mcaselector/package.nix
@@ -9,7 +9,7 @@
   jre,
 }:
 let
-  version = "2.8";
+  version = "2.9";
 
   jre' = jre.override {
     enableJavaFX = true;
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/Querz/mcaselector/releases/download/${finalAttrs.version}/mcaselector-${finalAttrs.version}.jar";
-    hash = "sha256-ZFBfOe35ybXUfmZpgfgePDqInU8SKzBlr34mn0jlNCM=";
+    hash = "sha256-jjXqpqURnOcRtTUwwiqqxTEzLo/f/aI1fRbrb1Iycmc=";
   };
 
   dontUnpack = true;
