From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.xfce: Test programs.thunar.plugins option
Date: Mon, 14 Jul 2025 12:03:47 +0000
Message-ID: <425075.patch.025e46892086@nixpkgs.nixlore.dev>
In-Reply-To: <425075@nixpkgs.nixlore.dev>
References: <425075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425075/commits/025e4689208688088209828f3bfc4ff2bcf7c321
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xfce.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/xfce.nix b/nixos/tests/xfce.nix
index 03921491c7b6..0b88fb18870f 100644
--- a/nixos/tests/xfce.nix
+++ b/nixos/tests/xfce.nix
@@ -19,6 +19,8 @@
 
       services.xserver.desktopManager.xfce.enable = true;
       environment.systemPackages = [ pkgs.xfce.xfce4-whiskermenu-plugin ];
+
+      programs.thunar.plugins = [ pkgs.xfce.thunar-archive-plugin ];
     };
 
   enableOCR = true;
