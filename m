From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runelite: 2.8.0 -> 2.8.1
Date: Sun, 29 Nov 2026 20:47:42 +0000
Message-ID: <595216.patch.72c978d76dd0@nixpkgs.nixlore.dev>
In-Reply-To: <595216@nixpkgs.nixlore.dev>
References: <595216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595216/commits/72c978d76dd08cb08f998f2299dbb6676f45d789
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ru/runelite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/runelite/package.nix b/pkgs/by-name/ru/runelite/package.nix
index e605072c9bd3..ddae68bbf3b5 100644
--- a/pkgs/by-name/ru/runelite/package.nix
+++ b/pkgs/by-name/ru/runelite/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "runelite";
-  version = "2.8.0";
+  version = "2.8.1";
 
   src = fetchFromGitHub {
     owner = "runelite";
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     # native/{dropt,sajson} for the macOS launcher
     fetchSubmodules = true;
-    hash = "sha256-obT2/n8RFz2TK0GHv4eD+VUann1Xa+JaHgYTtw1Gn4I=";
+    hash = "sha256-A56iTA8SUUv5y8TtHWbhfmApZaS/ZlhHN5eoDAmd0NM=";
   };
 
   desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
@@ -115,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 native/build/src/RuneLite $app/MacOS/RuneLite
     cp build/filtered-resources/Info.plist $app
     cp build/libs/RuneLite.jar $app/Resources
-    cp packr/macos-aarch64-config.json $app/Resources/config.json
+    cp native/config.json $app/Resources/config.json
     cp osx/runelite.icns $app/Resources/icons.icns
     ln -s ${jre.home} $app/Resources/jre
 
