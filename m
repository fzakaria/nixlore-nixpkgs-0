From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] airplay-cli: 0.5.15 -> 0.5.19
Date: Thu, 03 Dec 2026 01:20:41 +0000
Message-ID: <596876.patch.13cab61fc3f1@nixpkgs.nixlore.dev>
In-Reply-To: <596876@nixpkgs.nixlore.dev>
References: <596876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596876/commits/13cab61fc3f1da6db7b880332d99e26d1eb4aab6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/airplay-cli/compare/v0.5.15...v0.5.19
(cherry picked from commit 907295f7ffc5dc0f68e8e99eea8ebb0df99348c8)
---
 pkgs/by-name/ai/airplay-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/airplay-cli/package.nix b/pkgs/by-name/ai/airplay-cli/package.nix
index 3a2602f53188..00f24f578e26 100644
--- a/pkgs/by-name/ai/airplay-cli/package.nix
+++ b/pkgs/by-name/ai/airplay-cli/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "airplay-cli";
   # nixpkgs-update: no auto update
   # updated together with music-assistant
-  version = "0.5.15";
+  version = "0.5.19";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/music-assistant/server/blob/stable/Dockerfile#L7
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-ASZeFhMOEvga5vJ9Cu0QXFYkogv+sBaUZLyAl4ha/2s=";
+    hash = "sha256-hksEH/VRHNColJYqpXHZ3BVHSGUU8fsYtM3zVQAi7PY=";
   };
 
   postPatch = ''
