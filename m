From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] budgie-control-center: 2.1.0 -> 2.1.1
Date: Sun, 08 Mar 2026 06:05:29 +0000
Message-ID: <497820.patch.a7e0f3040b9d@nixpkgs.nixlore.dev>
In-Reply-To: <497820@nixpkgs.nixlore.dev>
References: <497820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497820/commits/a7e0f3040b9df5bad2e84f3cd03f1f04e7fd73e9
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BuddiesOfBudgie/budgie-control-center/compare/v2.1.0...v2.1.1
---
 pkgs/by-name/bu/budgie-control-center/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-control-center/package.nix b/pkgs/by-name/bu/budgie-control-center/package.nix
index 341af1c971dc..abfe40091aa8 100644
--- a/pkgs/by-name/bu/budgie-control-center/package.nix
+++ b/pkgs/by-name/bu/budgie-control-center/package.nix
@@ -5,7 +5,6 @@
   replaceVars,
   accountsservice,
   budgie-desktop,
-  cheese,
   colord,
   colord-gtk,
   cups,
@@ -19,7 +18,6 @@
   glibc,
   gnome,
   gst_all_1,
-  gnome-bluetooth_1_0,
   gnome-color-manager,
   gnome-desktop,
   gnome-settings-daemon,
@@ -72,14 +70,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-control-center";
-  version = "2.1.0";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "BuddiesOfBudgie";
     repo = "budgie-control-center";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-sdAzReZVAZ5omLOhly/l3buiw01eem+k9+3RbVPzS2g=";
+    hash = "sha256-UiKMYLQ44U4w9MdSTp/AJg3scOoSCeG6gXUBCrM9pc8=";
   };
 
   patches = [
@@ -117,8 +115,6 @@ stdenv.mkDerivation (finalAttrs: {
     glib-networking
     gnome-desktop
     gst_all_1.gstreamer
-    cheese
-    gnome-bluetooth_1_0
     gnome-settings-daemon
     gsettings-desktop-schemas
     gsound
