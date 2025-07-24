From: "Adam J. Butler" <85082674+adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] Update nixos/modules/services/misc/automatic-ripping-machine.nix
Date: Thu, 24 Jul 2025 04:00:37 +0000
Message-ID: <427952.patch.3bbe77a43749@nixpkgs.nixlore.dev>
In-Reply-To: <427952@nixpkgs.nixlore.dev>
References: <427952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427952/commits/3bbe77a437494adb8b5a6fa554c45538ee2a0215
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 nixos/modules/services/misc/automatic-ripping-machine.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/misc/automatic-ripping-machine.nix b/nixos/modules/services/misc/automatic-ripping-machine.nix
index e93c3c17f54a..f13e4b0a4fe9 100644
--- a/nixos/modules/services/misc/automatic-ripping-machine.nix
+++ b/nixos/modules/services/misc/automatic-ripping-machine.nix
@@ -1,6 +1,5 @@
 { lib, config, pkgs, ... }:
 
-with lib;
 
 let 
   cfg = config.services.arm;
