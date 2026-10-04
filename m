From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] airplay-cli: 0.5.3 -> 0.5.5
Date: Sun, 04 Oct 2026 20:55:21 +0000
Message-ID: <570284.patch.bb2330257331@nixpkgs.nixlore.dev>
In-Reply-To: <570284@nixpkgs.nixlore.dev>
References: <570284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570284/commits/bb233025733173e7c6cef39c83c75280bf98ea21
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/airplay-cli/compare/v0.5.3...v0.5.5
---
 pkgs/by-name/ai/airplay-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ai/airplay-cli/package.nix b/pkgs/by-name/ai/airplay-cli/package.nix
index 6189890e5c07..1521e6e28ab0 100644
--- a/pkgs/by-name/ai/airplay-cli/package.nix
+++ b/pkgs/by-name/ai/airplay-cli/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "airplay-cli";
   # nixpkgs-update: no auto update
   # updated together with music-assistant
-  version = "0.5.3";
+  version = "0.5.5";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/music-assistant/server/blob/stable/Dockerfile#L7
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-gd9s+TW6UH2o5z2mYt60WvRkXJP3PsrcexzEMdEmxkw=";
+    hash = "sha256-eVQIjZi04uHt7patM16bWMJMJRp+XoOTTTthxPdmiFA=";
   };
 
   postPatch = ''
