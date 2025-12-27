From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/40] nixos/tests/xfce: remove xfce scope references
Date: Sat, 27 Dec 2025 02:31:45 +0000
Message-ID: <474484.patch.99d0cbc8864e@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/99d0cbc8864e2cf65093ba65bfb73b08d3a661d4
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xfce.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/xfce.nix b/nixos/tests/xfce.nix
index dd86e8a099c1..6ac97b249991 100644
--- a/nixos/tests/xfce.nix
+++ b/nixos/tests/xfce.nix
@@ -20,7 +20,7 @@
       services.xserver.desktopManager.xfce.enable = true;
       environment.systemPackages = [ pkgs.xfce4-whiskermenu-plugin ];
 
-      programs.thunar.plugins = [ pkgs.xfce.thunar-archive-plugin ];
+      programs.thunar.plugins = [ pkgs.thunar-archive-plugin ];
       programs.ydotool.enable = true;
     };
 
