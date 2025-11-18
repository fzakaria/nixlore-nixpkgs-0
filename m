From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pantheon.switchboard-plug-notifications: 8.0.0 -> 8.0.1
Date: Tue, 18 Nov 2025 14:59:10 +0000
Message-ID: <462911.patch.94da98181458@nixpkgs.nixlore.dev>
In-Reply-To: <462911@nixpkgs.nixlore.dev>
References: <462911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462911/commits/94da98181458dd80e44579ae57716c4dcf496182
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/switchboard-plug-notifications/compare/8.0.0...8.0.1
---
 .../apps/switchboard-plugs/notifications/default.nix   | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/notifications/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/notifications/default.nix
index 47e52524b0f2..d7f776ba971e 100644
--- a/pkgs/desktops/pantheon/apps/switchboard-plugs/notifications/default.nix
+++ b/pkgs/desktops/pantheon/apps/switchboard-plugs/notifications/default.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation rec {
   pname = "switchboard-plug-notifications";
-  version = "8.0.0";
+  version = "8.0.1";
 
   src = fetchFromGitHub {
     owner = "elementary";
-    repo = "switchboard-plug-notifications";
-    rev = version;
-    sha256 = "sha256-53rpnp1RWdPofY00XWKiz8WDPC7RNMaGQFHBDzjsIt4=";
+    repo = "settings-notifications";
+    tag = version;
+    hash = "sha256-MYvSru/78jMhc1Rk8YuztajEdmRRssCFN7IMUHWzW78=";
   };
 
   nativeBuildInputs = [
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Switchboard Notifications Plug";
-    homepage = "https://github.com/elementary/switchboard-plug-notifications";
+    homepage = "https://github.com/elementary/settings-notifications";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
     teams = [ teams.pantheon ];
