From: "Vivek" <vivek@master-hax.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] import pkgs
Date: Tue, 25 Nov 2025 04:41:39 +0000
Message-ID: <464800.patch.15cf3f99ee02@nixpkgs.nixlore.dev>
In-Reply-To: <464800@nixpkgs.nixlore.dev>
References: <464800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464800/commits/15cf3f99ee0232e4e36499bc879a9b6788775751
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/nix-channel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
index 0b62434ec1eb..9f0100149eb8 100644
--- a/nixos/modules/config/nix-channel.nix
+++ b/nixos/modules/config/nix-channel.nix
@@ -6,7 +6,7 @@
   - ./nix.nix
   - ./nix-flakes.nix
 */
-{ config, lib, ... }:
+{ config, lib, pkgs, ... }:
 let
   inherit (lib)
     mkDefault
