From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] nixos/cosmic: make cosmic-initial-setup non-core
Date: Thu, 10 Dec 2026 17:36:34 +0000
Message-ID: <600436.patch.8ff352a34b06@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/8ff352a34b06161c3dfb361a72b11245ad523702
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

COSMIC does not crash if this is absent, which is the criterion for
inclusion in corePkgs.
---
 nixos/modules/services/desktop-managers/cosmic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 6367414da6c9..cab8cfb9fd4a 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -26,7 +26,6 @@ let
       cosmic-files
       config.services.displayManager.cosmic-greeter.package
       cosmic-idle
-      cosmic-initial-setup
       cosmic-launcher
       cosmic-notifications
       cosmic-osd
@@ -88,6 +87,7 @@ in
           alsa-utils
           cosmic-edit
           cosmic-icons
+          cosmic-initial-setup
           cosmic-monitor
           cosmic-player
           cosmic-randr
