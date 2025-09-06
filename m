From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] nixos/gnome-initial-setup: Remove gnome-welcome-tour service dependency
Date: Sat, 06 Sep 2025 17:35:56 +0000
Message-ID: <440720.patch.1ab8a3e101a3@nixpkgs.nixlore.dev>
In-Reply-To: <440720@nixpkgs.nixlore.dev>
References: <440720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440720/commits/1ab8a3e101a3b4b7e2497e02fd75ddb0bc55ea70
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been dropped in GNOME 40:

https://github.com/GNOME/gnome-initial-setup/commit/2bf1bcaa81c8733665cc33be78652969dd07cd9e
---
 nixos/modules/services/desktops/gnome/gnome-initial-setup.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
index 81779c282db2..cf22fc7e5ce6 100644
--- a/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
+++ b/nixos/modules/services/desktops/gnome/gnome-initial-setup.nix
@@ -79,7 +79,6 @@ in
     systemd.user.targets."gnome-session".wants = [
       "gnome-initial-setup-copy-worker.service"
       "gnome-initial-setup-first-login.service"
-      "gnome-welcome-tour.service"
     ];
 
     systemd.user.targets."gnome-session@gnome-initial-setup".wants = [
