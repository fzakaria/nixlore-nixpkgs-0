From: "Geoffry Song" <goffrie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/oo7: remove oo7-server dbus package
Date: Sat, 07 Nov 2026 01:11:57 +0000
Message-ID: <584231.patch.f5719a569962@nixpkgs.nixlore.dev>
In-Reply-To: <584231@nixpkgs.nixlore.dev>
References: <584231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584231/commits/f5719a569962dd9ceacb8ca9ea66405bbe248fa6
X-GitHub-Login: goffrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream removed the dbus service file in 0.7.0, so this doesn't do
anything any more.
---
 nixos/modules/services/desktops/oo7.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/desktops/oo7.nix b/nixos/modules/services/desktops/oo7.nix
index 3053354a18d7..0c71553cf6b9 100644
--- a/nixos/modules/services/desktops/oo7.nix
+++ b/nixos/modules/services/desktops/oo7.nix
@@ -16,7 +16,6 @@ in
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ pkgs.oo7 ];
-    services.dbus.packages = [ pkgs.oo7-server ];
 
     systemd = {
       packages = [ pkgs.oo7-server ];
