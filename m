From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] pantheon.switchboard-plug-mouse-touchpad: 8.0.2 -> 8.0.3
Date: Tue, 18 Nov 2025 14:59:07 +0000
Message-ID: <462911.patch.ccaca8b87f04@nixpkgs.nixlore.dev>
In-Reply-To: <462911@nixpkgs.nixlore.dev>
References: <462911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462911/commits/ccaca8b87f0443a11584f6afa9cbeb00961a52dc
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/switchboard-plug-mouse-touchpad/compare/8.0.2...8.0.3
---
 .../apps/switchboard-plugs/mouse-touchpad/default.nix  | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/mouse-touchpad/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/mouse-touchpad/default.nix
index 9c8d0274dec2..3c7613cf34a0 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/mouse-touchpad/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/mouse-touchpad/default.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "switchboard-plug-mouse-touchpad";
-  version = "8.0.2";
+  version = "8.0.3";
 
   src = fetchFromGitHub {
     owner = "elementary";
-    repo = "switchboard-plug-mouse-touchpad";
-    rev = version;
-    sha256 = "sha256-332y3D3T90G6bDVacRm3a1p4mLK3vsW8sBvre5lW/mk=";
+    repo = "settings-mouse-touchpad";
+    tag = version;
+    hash = "sha256-Txm6iVwhuqfLrmAVgXeNB0p6PVEenvSSHurMrXoeHoY=";
   };
 
   patches = [
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Switchboard Mouse & Touchpad Plug";
-    homepage = "https://github.com/elementary/switchboard-plug-mouse-touchpad";
+    homepage = "https://github.com/elementary/settings-mouse-touchpad";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
     teams = [ teams.pantheon ];
