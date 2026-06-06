From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "nixos/pantheon: Disable x-d-p-pantheon"
Date: Sat, 06 Jun 2026 15:13:23 +0000
Message-ID: <528840.patch.017f9c8decee@nixpkgs.nixlore.dev>
In-Reply-To: <528840@nixpkgs.nixlore.dev>
References: <528840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528840/commits/017f9c8decee6f3385eafb11314023288d13542b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 10cea96468c86e915d18b07306fb3308f1a810a9.

The linked issue has been fixed.

(cherry picked from commit e3e7b79a30ca7c8a035b139c8f3bde1f116aaebb)
---
 nixos/modules/services/desktop-managers/pantheon.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/desktop-managers/pantheon.nix b/nixos/modules/services/desktop-managers/pantheon.nix
index b9498a0adb83..9fb10221e418 100644
--- a/nixos/modules/services/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/desktop-managers/pantheon.nix
@@ -276,8 +276,7 @@ in
         ++ (with pkgs.pantheon; [
           elementary-files
           elementary-settings-daemon
-          # https://github.com/elementary/portals/issues/157
-          # xdg-desktop-portal-pantheon
+          xdg-desktop-portal-pantheon
         ])
       ) config.environment.pantheon.excludePackages;
 
