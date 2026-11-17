From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] airplay-cli: 0.5.8 -> 0.5.12
Date: Tue, 17 Nov 2026 00:57:30 +0000
Message-ID: <589264.patch.29061d427cf5@nixpkgs.nixlore.dev>
In-Reply-To: <589264@nixpkgs.nixlore.dev>
References: <589264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589264/commits/29061d427cf55d6a4e9e53cc77534d53c75ddedc
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/airplay-cli/compare/v0.5.8...v0.5.12
---
 pkgs/by-name/ai/airplay-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/airplay-cli/package.nix b/pkgs/by-name/ai/airplay-cli/package.nix
index c43c0d3bd634..8a942044febd 100644
--- a/pkgs/by-name/ai/airplay-cli/package.nix
+++ b/pkgs/by-name/ai/airplay-cli/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "airplay-cli";
   # nixpkgs-update: no auto update
   # updated together with music-assistant
-  version = "0.5.8";
+  version = "0.5.12";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/music-assistant/server/blob/stable/Dockerfile#L7
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-t6VUcJrfOCckslEfJou/RpxvmATfSAH2RReM+M1xXro=";
+    hash = "sha256-hOc2TvdoZGcN6YMetk1cb3yMo/efO2LeVE0KJhixAbA=";
   };
 
   postPatch = ''
