From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-ucm-conf-asahi: 8 -> 9
Date: Tue, 23 Jun 2026 08:55:12 +0000
Message-ID: <534522.patch.779c8b826c58@nixpkgs.nixlore.dev>
In-Reply-To: <534522@nixpkgs.nixlore.dev>
References: <534522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534522/commits/779c8b826c58c129ed18e28dfc5a05bc7040f8ea
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AsahiLinux/alsa-ucm-conf-asahi/releases/tag/v9
Diff: https://github.com/AsahiLinux/alsa-ucm-conf-asahi/compare/v8...v9
---
 pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix b/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
index ba4df31df4ea..f52781a1dbe2 100644
--- a/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
@@ -9,13 +9,13 @@
 let
   alsa-ucm-conf-asahi = stdenvNoCC.mkDerivation (finalAttrs: {
     pname = "alsa-ucm-conf-asahi";
-    version = "8";
+    version = "9";
 
     src = fetchFromGitHub {
       owner = "AsahiLinux";
       repo = "alsa-ucm-conf-asahi";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-FPrAzscc1ICSCQSqULaGLqG4UCq8GZU9XLV7TUSBBRM=";
+      hash = "sha256-F+NiEP4EKLUVV2oHSVY+fkXlzXcLyywNOolUy9DO8sI=";
     };
 
     installPhase = ''
