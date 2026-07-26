From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] music-assistant-desktop: 0.5.9 -> 0.6.0
Date: Sun, 26 Jul 2026 23:51:50 +0000
Message-ID: <546124.patch.40ef2dd07526@nixpkgs.nixlore.dev>
In-Reply-To: <546124@nixpkgs.nixlore.dev>
References: <546124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546124/commits/40ef2dd075264182da55de03c72fe701d15584fd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/desktop-app/compare/0.5.9...0.6.0

Changelog: https://github.com/music-assistant/desktop-app/releases/tag/0.6.0
---
 pkgs/by-name/mu/music-assistant-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant-desktop/package.nix b/pkgs/by-name/mu/music-assistant-desktop/package.nix
index 765490cdff45..240d66fc5ec4 100644
--- a/pkgs/by-name/mu/music-assistant-desktop/package.nix
+++ b/pkgs/by-name/mu/music-assistant-desktop/package.nix
@@ -32,13 +32,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "music-assistant-desktop";
-  version = "0.5.9";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "desktop-app";
     tag = finalAttrs.version;
-    hash = "sha256-hkG0e/WlnEQXdaYlE9tebzzE63l4RuwCVjHQVTcTo6Y=";
+    hash = "sha256-GFe+2+/JPuDb11LGDOqYBu4+J1qkRZUzL+g9HSzxoOs=";
   };
 
   patches = [
