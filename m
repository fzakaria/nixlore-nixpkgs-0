From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/cinnamon: Add gucharmap
Date: Tue, 25 Nov 2025 14:30:45 +0000
Message-ID: <464948.patch.df161c986a96@nixpkgs.nixlore.dev>
In-Reply-To: <464948@nixpkgs.nixlore.dev>
References: <464948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464948/commits/df161c986a96c58f4db8cb68cb888eedef8a75f7
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/cinnamon/blob/6.4.13/files/usr/share/cinnamon/applets/keyboard%40cinnamon.org/applet.js#L256
---
 nixos/modules/services/x11/desktop-managers/cinnamon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 6b118a769e33..9368300ab93a 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -270,6 +270,7 @@ in
           gnome-calendar
           gnome-screenshot
           file-roller
+          gucharmap
         ] config.environment.cinnamon.excludePackages;
     })
   ];
