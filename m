From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/pantheon: Add elementary-monitor
Date: Fri, 10 Oct 2025 14:27:07 +0000
Message-ID: <450691.patch.44a1a68766ef@nixpkgs.nixlore.dev>
In-Reply-To: <450691@nixpkgs.nixlore.dev>
References: <450691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450691/commits/44a1a68766efa04db17a1bbeb31c32280df6ac84
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/monitor/blob/8.0.0-debian/debian/rules#L16
https://github.com/elementary/seeds/commit/ace5f7118ba938a5f552572f5e7f3511e63c9cbf
---
 nixos/modules/services/desktop-managers/pantheon.nix | 1 +
 pkgs/desktops/pantheon/default.nix                   | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index 5b24304b4993..9eca235f8740 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -322,6 +322,7 @@ in
             elementary-files
             elementary-mail
             elementary-maps
+            elementary-monitor
             elementary-music
             elementary-photos
             elementary-screenshot
diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
index 2a37d4bf0d31..9b2b97dc3fc4 100644
--- a/pkgs/desktops/pantheon/default.nix
+++ b/pkgs/desktops/pantheon/default.nix
@@ -29,6 +29,7 @@ lib.makeScope pkgs.newScope (
     ];
 
     wingpanelIndicators = [
+      elementary-monitor
       wingpanel-applications-menu
       wingpanel-indicator-bluetooth
       wingpanel-indicator-datetime
