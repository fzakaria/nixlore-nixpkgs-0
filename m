From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/xfce: Enable gnome-keyring
Date: Tue, 03 Mar 2026 12:09:44 +0000
Message-ID: <496192.patch.f6f7c3e2fc38@nixpkgs.nixlore.dev>
In-Reply-To: <496192@nixpkgs.nixlore.dev>
References: <496192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496192/commits/f6f7c3e2fc3859b650fc24b911994997a59016c7
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/xfce4-session/-/commit/4b5aca3b7daa33745e37d75cab474725305d2f07
---
 nixos/modules/services/x11/desktop-managers/xfce.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/xfce.nix b/nixos/modules/services/x11/desktop-managers/xfce.nix
index 941f06ae6edf..55da49799e31 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce.nix
@@ -224,6 +224,7 @@ in
     services.accounts-daemon.enable = true;
     services.upower.enable = config.powerManagement.enable;
     services.gnome.glib-networking.enable = true;
+    services.gnome.gnome-keyring.enable = mkDefault true;
     services.gvfs.enable = true;
     services.tumbler.enable = true;
     services.system-config-printer.enable = (mkIf config.services.printing.enable (mkDefault true));
