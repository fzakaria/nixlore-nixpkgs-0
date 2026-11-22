From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] airplay-cli: 0.5.12 -> 0.5.15
Date: Sun, 22 Nov 2026 05:44:44 +0000
Message-ID: <591600.patch.fe899509e573@nixpkgs.nixlore.dev>
In-Reply-To: <591600@nixpkgs.nixlore.dev>
References: <591600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591600/commits/fe899509e573444dd43a3152d01df6314c5e76c5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/airplay-cli/compare/v0.5.12...v0.5.15
---
 pkgs/by-name/ai/airplay-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/airplay-cli/package.nix b/pkgs/by-name/ai/airplay-cli/package.nix
index 8a942044febd..3a2602f53188 100644
--- a/pkgs/by-name/ai/airplay-cli/package.nix
+++ b/pkgs/by-name/ai/airplay-cli/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "airplay-cli";
   # nixpkgs-update: no auto update
   # updated together with music-assistant
-  version = "0.5.12";
+  version = "0.5.15";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/music-assistant/server/blob/stable/Dockerfile#L7
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-hOc2TvdoZGcN6YMetk1cb3yMo/efO2LeVE0KJhixAbA=";
+    hash = "sha256-ASZeFhMOEvga5vJ9Cu0QXFYkogv+sBaUZLyAl4ha/2s=";
   };
 
   postPatch = ''
