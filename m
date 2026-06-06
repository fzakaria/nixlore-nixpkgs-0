From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] principia: 2025.04.05 -> 2026.06.06
Date: Sat, 06 Jun 2026 11:59:54 +0000
Message-ID: <528769.patch.ad68e8293e0b@nixpkgs.nixlore.dev>
In-Reply-To: <528769@nixpkgs.nixlore.dev>
References: <528769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528769/commits/ad68e8293e0b64973789b162403290e7c045cf49
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bithack/principia/compare/2025.04.05...2026.06.06
Release: https://github.com/Bithack/principia/releases/tag/2026.06.06
Changelog: https://principia-web.se/wiki/Changelog#2026-06-06
---
 pkgs/by-name/pr/principia/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/principia/package.nix b/pkgs/by-name/pr/principia/package.nix
index 215ca3f423cf..86e4ef2a55d0 100644
--- a/pkgs/by-name/pr/principia/package.nix
+++ b/pkgs/by-name/pr/principia/package.nix
@@ -8,7 +8,6 @@
 
   curl,
   freetype,
-  glew,
   gtk3,
   libGL,
   libjpeg,
@@ -22,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "principia";
-  version = "2025.04.05";
+  version = "2026.06.06";
 
   src = fetchFromGitHub {
     owner = "Bithack";
     repo = "principia";
     rev = finalAttrs.version;
-    hash = "sha256-cXtc1E4iJf3//UyzZzhky/NV7zk4959xSwGLHdCeyk0=";
+    hash = "sha256-FLMEOpgESsGYvVejea59xbBcVWGUp7qgZLCDugolMXk=";
   };
 
   nativeBuildInputs = [
@@ -40,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     curl
     freetype
-    glew
     gtk3
     libGL
     libjpeg
