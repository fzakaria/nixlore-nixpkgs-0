From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] signal-desktop: 7.75.0 -> 7.75.1
Date: Thu, 23 Oct 2025 12:09:33 +0000
Message-ID: <454870.patch.3dc103c1ff27@nixpkgs.nixlore.dev>
In-Reply-To: <454870@nixpkgs.nixlore.dev>
References: <454870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454870/commits/3dc103c1ff27b5d4c3ed2bf71bf970053622e773
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/signalapp/Signal-Desktop/releases/tag/v7.75.1
(cherry picked from commit cdeec81a567f40c5842ac241285231d47fc71c4f)
---
 pkgs/by-name/si/signal-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 0b00c7d2f09f..f3c268e54dfc 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -50,13 +50,13 @@ let
     '';
   });
 
-  version = "7.75.0";
+  version = "7.75.1";
 
   src = fetchFromGitHub {
     owner = "signalapp";
     repo = "Signal-Desktop";
     tag = "v${version}";
-    hash = "sha256-Abt0Rh+6hDLIfHtiTZZCZuKf4SCBLu917wopV6H7n+I=";
+    hash = "sha256-l5fMVXwuXHaGcBuemkwzUcEuktTseGL2k13oxoo81+0=";
   };
 
   sticker-creator = stdenv.mkDerivation (finalAttrs: {
@@ -140,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
     SIGNAL_ENV = "production";
-    SOURCE_DATE_EPOCH = 1760562217;
+    SOURCE_DATE_EPOCH = 1760633959;
   };
 
   preBuild = ''
