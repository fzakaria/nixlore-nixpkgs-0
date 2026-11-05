From: "igorgbr" <igorgphotoarte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/plasma6: add qtwebengine to required packages
Date: Thu, 05 Nov 2026 20:21:03 +0000
Message-ID: <583773.patch.4f44b36b9d30@nixpkgs.nixlore.dev>
In-Reply-To: <583773@nixpkgs.nixlore.dev>
References: <583773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583773/commits/4f44b36b9d30fdf0ac678e55423e892f9502170e
X-GitHub-Login: igorgbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/desktop-managers/plasma6.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/plasma6.nix b/nixos/modules/services/desktop-managers/plasma6.nix
index 81a9f87f4b2c..8b59f57e62a4 100644
--- a/nixos/modules/services/desktop-managers/plasma6.nix
+++ b/nixos/modules/services/desktop-managers/plasma6.nix
@@ -136,6 +136,7 @@ in
 
           # misc Plasma extras
           kdeplasma-addons
+          qtwebengine # QML module for the Web Browser and Dictionary applets in kdeplasma-addons
           pkgs.xdg-user-dirs # recommended upstream
 
           # Plasma utilities
