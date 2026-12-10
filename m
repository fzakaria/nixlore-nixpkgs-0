From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant-desktop: 0.8.0 -> 0.8.2
Date: Thu, 10 Dec 2026 23:02:23 +0000
Message-ID: <600543.patch.365cf5ca0aab@nixpkgs.nixlore.dev>
In-Reply-To: <600543@nixpkgs.nixlore.dev>
References: <600543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600543/commits/365cf5ca0aab4671b9ded46d1da177895ad944ad
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/desktop-app/compare/0.8.0...0.8.2

Changelog: https://github.com/music-assistant/desktop-app/releases/tag/0.8.2
---
 pkgs/by-name/mu/music-assistant-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant-desktop/package.nix b/pkgs/by-name/mu/music-assistant-desktop/package.nix
index c814cd8e7f3c..184d4b38be57 100644
--- a/pkgs/by-name/mu/music-assistant-desktop/package.nix
+++ b/pkgs/by-name/mu/music-assistant-desktop/package.nix
@@ -33,13 +33,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "music-assistant-desktop";
-  version = "0.8.0";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "desktop-app";
     tag = finalAttrs.version;
-    hash = "sha256-UvoRsQPoATdpgLe4QTepXU4I36hORNRxQ35lcJTwexc=";
+    hash = "sha256-tFDQxmH3Gg7Tmwkj7nzf507r/woFGB7o78RX+mGYWis=";
   };
 
   patches = [
