From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rectangle: 2.0.3 -> 2.0.4
Date: Thu, 22 Oct 2026 19:22:02 +0000
Message-ID: <577500.patch.4eb13fd34e95@nixpkgs.nixlore.dev>
In-Reply-To: <577500@nixpkgs.nixlore.dev>
References: <577500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577500/commits/4eb13fd34e95ca48e673f09238b0d7574b3eeae1
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rectangle/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rectangle/package.nix b/pkgs/by-name/re/rectangle/package.nix
index 5440b05aa691..e5bb990d669f 100644
--- a/pkgs/by-name/re/rectangle/package.nix
+++ b/pkgs/by-name/re/rectangle/package.nix
@@ -111,7 +111,7 @@ let
       CFBundleIdentifier = "com.knollsoft.Rectangle";
       CFBundleName = "Rectangle";
       CFBundleShortVersionString = version;
-      CFBundleVersion = "100";
+      CFBundleVersion = "110";
       CFBundleURLTypes = [ { CFBundleURLSchemes = [ "rectangle" ]; } ];
       CFBundleIconFile = "AppIcon";
       CFBundleIconName = "AppIcon";
@@ -125,13 +125,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "rectangle";
-  version = "2.0.3";
+  version = "2.0.4";
 
   src = fetchFromGitHub {
     owner = "rxhanson";
     repo = "Rectangle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pcDl+GHBgPHysS5q0pQgQbbMOAzsTvA/KJ2N+OlPIoA=";
+    hash = "sha256-je+LQWsbM8PB8iSz8qW/PpY+bO1KEE60JSr+HZxkGlc=";
   };
 
   nativeBuildInputs = [
