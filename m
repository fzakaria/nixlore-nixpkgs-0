From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] pixelflasher: 8.0.1.0 -> 8.0.3.1
Date: Thu, 31 Jul 2025 12:06:32 +0000
Message-ID: <429827.patch.cda6299e3b7d@nixpkgs.nixlore.dev>
In-Reply-To: <429827@nixpkgs.nixlore.dev>
References: <429827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429827/commits/cda6299e3b7dc710e4abb0ecd202477eea9d5580
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/badabing2005/PixelFlasher/compare/refs/tags/v8.0.1.0...refs/tags/v8.0.3.1

Changelog: https://github.com/badabing2005/PixelFlasher/releases/tag/v8.0.2.0
           https://github.com/badabing2005/PixelFlasher/releases/tag/v8.0.2.1
           https://github.com/badabing2005/PixelFlasher/releases/tag/v8.0.3.1
(cherry picked from commit 91f1233f54d5ea480bfa7d8e32c92729ec2e4448)
---
 pkgs/by-name/pi/pixelflasher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pixelflasher/package.nix b/pkgs/by-name/pi/pixelflasher/package.nix
index 71d9e9c4dc6b..c99ce371623b 100644
--- a/pkgs/by-name/pi/pixelflasher/package.nix
+++ b/pkgs/by-name/pi/pixelflasher/package.nix
@@ -10,14 +10,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "pixelflasher";
-  version = "8.0.1.0";
+  version = "8.0.3.1";
   format = "other";
 
   src = fetchFromGitHub {
     owner = "badabing2005";
     repo = "PixelFlasher";
     tag = "v${version}";
-    hash = "sha256-3cIrQ5MbYfWpxFZBJTg0h/Q8PHsWP4KYZvGUnhMEjK4=";
+    hash = "sha256-5Cvwbt5+t0N09gEXvNb79sNIb6oFO+956Dfd5S0R2RU=";
   };
 
   desktopItems = [
@@ -44,7 +44,7 @@ python3Packages.buildPythonApplication rec {
     markdown
     platformdirs
     polib
-    protobuf4
+    protobuf
     psutil
     pyperclip
     requests
