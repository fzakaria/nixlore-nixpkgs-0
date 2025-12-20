From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] nixos/tests/xfce: update panel plugin to top-level
Date: Sat, 20 Dec 2025 03:02:26 +0000
Message-ID: <472595.patch.e318f6090194@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595/commits/e318f6090194d855ef7798aca6e804c0afe079cc
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xfce.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/xfce.nix b/nixos/tests/xfce.nix
index ae203c5ca26d..dd86e8a099c1 100644
--- a/nixos/tests/xfce.nix
+++ b/nixos/tests/xfce.nix
@@ -18,7 +18,7 @@
       };
 
       services.xserver.desktopManager.xfce.enable = true;
-      environment.systemPackages = [ pkgs.xfce.xfce4-whiskermenu-plugin ];
+      environment.systemPackages = [ pkgs.xfce4-whiskermenu-plugin ];
 
       programs.thunar.plugins = [ pkgs.xfce.thunar-archive-plugin ];
       programs.ydotool.enable = true;
