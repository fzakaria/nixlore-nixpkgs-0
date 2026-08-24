From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] music-assistant-desktop: 0.6.2 -> 0.6.3
Date: Mon, 24 Aug 2026 22:05:34 +0000
Message-ID: <556231.patch.2f6882171c22@nixpkgs.nixlore.dev>
In-Reply-To: <556231@nixpkgs.nixlore.dev>
References: <556231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556231/commits/2f6882171c220a0937691436009a8573ec908114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/desktop-app/compare/0.6.2...0.6.3

Changelog: https://github.com/music-assistant/desktop-app/releases/tag/0.6.3
---
 pkgs/by-name/mu/music-assistant-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/music-assistant-desktop/package.nix b/pkgs/by-name/mu/music-assistant-desktop/package.nix
index 55bcc6a66ff7..0d431471a9ed 100644
--- a/pkgs/by-name/mu/music-assistant-desktop/package.nix
+++ b/pkgs/by-name/mu/music-assistant-desktop/package.nix
@@ -32,13 +32,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "music-assistant-desktop";
-  version = "0.6.2";
+  version = "0.6.3";
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "desktop-app";
     tag = finalAttrs.version;
-    hash = "sha256-d9dC6YiF4xIM2hVA2lX5B8qt5dnDFSG/MAZhQdZf8q4=";
+    hash = "sha256-iv5IWbvQhkzSE82TIVFuHu+6UAqPBLtJwrJcrbCyK2s=";
   };
 
   patches = [
