From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rectangle: 2.0.4 -> 2.0.5
Date: Mon, 30 Nov 2026 11:18:31 +0000
Message-ID: <595516.patch.08f04cb06d53@nixpkgs.nixlore.dev>
In-Reply-To: <595516@nixpkgs.nixlore.dev>
References: <595516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595516/commits/08f04cb06d5322dcad0cf0d295679546b8591bda
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 00edee3b52b3091c4826f42a0b5c94fc66df524c)
---
 pkgs/by-name/re/rectangle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rectangle/package.nix b/pkgs/by-name/re/rectangle/package.nix
index a30258be60a3..4378c63f2a80 100644
--- a/pkgs/by-name/re/rectangle/package.nix
+++ b/pkgs/by-name/re/rectangle/package.nix
@@ -111,7 +111,7 @@ let
       CFBundleIdentifier = "com.knollsoft.Rectangle";
       CFBundleName = "Rectangle";
       CFBundleShortVersionString = version;
-      CFBundleVersion = "110";
+      CFBundleVersion = "112";
       CFBundleURLTypes = [ { CFBundleURLSchemes = [ "rectangle" ]; } ];
       CFBundleIconFile = "AppIcon";
       CFBundleIconName = "AppIcon";
@@ -125,13 +125,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rectangle";
-  version = "2.0.4";
+  version = "2.0.5";
 
   src = fetchFromGitHub {
     owner = "rxhanson";
     repo = "Rectangle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-je+LQWsbM8PB8iSz8qW/PpY+bO1KEE60JSr+HZxkGlc=";
+    hash = "sha256-/BXzh/pnUFr36r4y6kl6gcGKjyMadtdRL7wGs5bRGy0=";
   };
 
   nativeBuildInputs = [
