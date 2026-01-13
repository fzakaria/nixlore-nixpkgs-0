From: "strangeglyph" <github@accounts.apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sabnzbd: bump version threshold for allowConfigWrite flag
Date: Tue, 13 Jan 2026 20:17:30 +0000
Message-ID: <479803.patch.3e4e34e0988c@nixpkgs.nixlore.dev>
In-Reply-To: <479803@nixpkgs.nixlore.dev>
References: <479803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479803/commits/3e4e34e0988c9cfab6d2b66bf791d88f9f0ff823
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was originally written with the goal of getting it merged in time for 25.11. Since it'll now only hit stable with 26.05, this should be bumped
---
 nixos/modules/services/networking/sabnzbd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/sabnzbd/default.nix b/nixos/modules/services/networking/sabnzbd/default.nix
index e44053344ac3..8b7cfce32514 100644
--- a/nixos/modules/services/networking/sabnzbd/default.nix
+++ b/nixos/modules/services/networking/sabnzbd/default.nix
@@ -171,7 +171,7 @@ in
           a writeable configuration, such as quota tracking, enable
           this option.
         '';
-        default = lib.versionOlder config.system.stateVersion "25.11";
+        default = lib.versionOlder config.system.stateVersion "26.05";
       };
 
       settings = mkOption {
