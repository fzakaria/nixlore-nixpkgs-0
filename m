From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pantheon.elementary-gsettings-schemas: Add evolution-data-server
Date: Thu, 05 Feb 2026 16:09:42 +0000
Message-ID: <487320.patch.dc083cc952ee@nixpkgs.nixlore.dev>
In-Reply-To: <487320@nixpkgs.nixlore.dev>
References: <487320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487320/commits/dc083cc952ee38c88bc419155670513355808438
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/default-settings/commit/e91cdb0f4ba80cb09d823fbfa5556e3473c76997
---
 .../pantheon/desktop/elementary-gsettings-schemas/default.nix   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/pantheon/desktop/elementary-gsettings-schemas/default.nix b/pkgs/desktops/pantheon/desktop/elementary-gsettings-schemas/default.nix
index 345ebfa20fb3..1b9945ca77be 100644
--- a/pkgs/desktops/pantheon/desktop/elementary-gsettings-schemas/default.nix
+++ b/pkgs/desktops/pantheon/desktop/elementary-gsettings-schemas/default.nix
@@ -8,6 +8,7 @@
   gnome-settings-daemon,
   gtk3,
   elementary-dock,
+  evolution-data-server,
   gsettings-desktop-schemas,
   extraGSettingsOverrides ? "",
   extraGSettingsOverridePackages ? [ ],
@@ -19,6 +20,7 @@ let
 
   gsettingsOverridePackages = [
     elementary-dock
+    evolution-data-server
     gnome-settings-daemon
     gala
     gsettings-desktop-schemas
