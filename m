From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pantheon.elementary-greeter: 8.1.0 -> 8.1.1
Date: Wed, 26 Nov 2025 13:42:34 +0000
Message-ID: <465266.patch.c61f62c4339b@nixpkgs.nixlore.dev>
In-Reply-To: <465266@nixpkgs.nixlore.dev>
References: <465266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465266/commits/c61f62c4339bc22d0f947d89433aa90dcaca9593
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/greeter/compare/8.1.0...8.1.1

Closes #465129.
---
 .../pantheon/desktop/elementary-greeter/default.nix         | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
index 410f85c6184b..8e33f41c65ed 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-greeter/default.nix
@@ -27,20 +27,19 @@
   lightdm,
   gdk-pixbuf,
   dbus,
-  accountsservice,
   wayland-scanner,
   wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation rec {
   pname = "elementary-greeter";
-  version = "8.1.0";
+  version = "8.1.1";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "greeter";
     tag = version;
-    hash = "sha256-lOk5H1uuaf2Q+z+hRLyhtKAHq+3ibtBzWI7r87KpKgQ=";
+    hash = "sha256-eoZ4WkIUesWTFipC6ji1QdU0dy9iMGCbQSkI74c0VRA=";
   };
 
   patches = [
@@ -64,7 +63,6 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    accountsservice
     elementary-icon-theme
     elementary-settings-daemon
     gala # for io.elementary.desktop.background
