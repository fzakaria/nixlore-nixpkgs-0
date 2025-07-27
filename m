From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cosmic: drop services.graphical-desktop
Date: Sun, 27 Jul 2025 14:35:06 +0000
Message-ID: <428851.patch.ecb4bd6495b1@nixpkgs.nixlore.dev>
In-Reply-To: <428851@nixpkgs.nixlore.dev>
References: <428851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428851/commits/ecb4bd6495b1beeaeda009f89d7072fdcd31cfdd
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addressed by greetd enabling services.displayManager
---
 nixos/modules/services/desktop-managers/cosmic.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 52cb480a7248..93017659bea5 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -99,9 +99,6 @@ in
       )
     ) config.environment.cosmic.excludePackages;
 
-    # Distro-wide defaults for graphical sessions
-    services.graphical-desktop.enable = true;
-
     xdg = {
       icons.fallbackCursorThemes = lib.mkDefault [ "Cosmic" ];
 
