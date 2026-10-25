From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.modernx-zydezu: 0.4.7 -> 0.4.8
Date: Sun, 25 Oct 2026 18:56:03 +0000
Message-ID: <578940.patch.451e0903fd95@nixpkgs.nixlore.dev>
In-Reply-To: <578940@nixpkgs.nixlore.dev>
References: <578940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578940/commits/451e0903fd95389ef2e53aa53e9cbdf0e68fc7d3
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/modernx-zydezu.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/modernx-zydezu.nix b/pkgs/by-name/mp/mpv/scripts/modernx-zydezu.nix
index ddbedabd96b4..366571e3cb34 100644
--- a/pkgs/by-name/mp/mpv/scripts/modernx-zydezu.nix
+++ b/pkgs/by-name/mp/mpv/scripts/modernx-zydezu.nix
@@ -8,14 +8,14 @@
 }:
 buildLua (finalAttrs: {
   pname = "modernx-zydezu";
-  version = "0.4.7";
+  version = "0.4.8";
 
   scriptPath = "modernx.lua";
   src = fetchFromGitHub {
     owner = "zydezu";
     repo = "ModernX";
-    rev = finalAttrs.version;
-    hash = "sha256-EekTzSC2Komh3H18IK1xr5bpQuAlulsc6CnmGb4aZ+A=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-kUqwksdNf8xWmzF+ZRy1VZQ/tQWhEOC7TeyOoyrWsvg=";
   };
 
   nativeBuildInputs = [ installFonts ];
@@ -29,7 +29,7 @@ buildLua (finalAttrs: {
 
   meta = {
     description = "Modern OSC UI replacement for MPV that retains the functionality of the default OSC";
-    changelog = "https://github.com/zydezu/ModernX/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/zydezu/ModernX/releases/tag/v${finalAttrs.version}";
     homepage = "https://github.com/zydezu/ModernX";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
