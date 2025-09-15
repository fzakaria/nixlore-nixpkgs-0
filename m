From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/pantheon: Drop services.xserver.updateDbusEnvironment
Date: Mon, 15 Sep 2025 14:26:19 +0000
Message-ID: <443176.patch.bea21f650faf@nixpkgs.nixlore.dev>
In-Reply-To: <443176@nixpkgs.nixlore.dev>
References: <443176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443176/commits/bea21f650faf5c5631800d0b5b9fe6e1d9d95ae8
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never useful, see issue 209847.
---
 nixos/modules/services/desktop-managers/pantheon.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index d8beeca81b0d..2384cda86c50 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -173,7 +173,6 @@ in
       services.upower.enable = config.powerManagement.enable;
       services.libinput.enable = mkDefault true;
       services.switcherooControl.enable = mkDefault true;
-      services.xserver.updateDbusEnvironment = true;
       services.zeitgeist.enable = mkDefault true;
       services.geoclue2.enable = mkDefault true;
       # pantheon has pantheon-agent-geoclue2
