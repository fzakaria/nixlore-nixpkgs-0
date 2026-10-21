From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] airplay-cli: 0.5.5 -> 0.5.8
Date: Wed, 21 Oct 2026 20:41:06 +0000
Message-ID: <576995.patch.41eab289533c@nixpkgs.nixlore.dev>
In-Reply-To: <576995@nixpkgs.nixlore.dev>
References: <576995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576995/commits/41eab289533c09d89153a096c7982ff32a81235a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/airplay-cli/compare/v0.5.5...v0.5.8
---
 pkgs/by-name/ai/airplay-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/airplay-cli/package.nix b/pkgs/by-name/ai/airplay-cli/package.nix
index 1521e6e28ab0..c43c0d3bd634 100644
--- a/pkgs/by-name/ai/airplay-cli/package.nix
+++ b/pkgs/by-name/ai/airplay-cli/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "airplay-cli";
   # nixpkgs-update: no auto update
   # updated together with music-assistant
-  version = "0.5.5";
+  version = "0.5.8";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/music-assistant/server/blob/stable/Dockerfile#L7
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-eVQIjZi04uHt7patM16bWMJMJRp+XoOTTTthxPdmiFA=";
+    hash = "sha256-t6VUcJrfOCckslEfJou/RpxvmATfSAH2RReM+M1xXro=";
   };
 
   postPatch = ''
