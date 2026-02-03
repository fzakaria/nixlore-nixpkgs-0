From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wmii: switch to pkgs.wmii
Date: Tue, 03 Feb 2026 01:36:17 +0000
Message-ID: <486457.patch.3dac931e5c0a@nixpkgs.nixlore.dev>
In-Reply-To: <486457@nixpkgs.nixlore.dev>
References: <486457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486457/commits/3dac931e5c0a759527af6882e90b9f479b45bffa
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/wmii.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/wmii.nix b/nixos/modules/services/x11/window-managers/wmii.nix
index a2363eee6056..8ca65f0e6543 100644
--- a/nixos/modules/services/x11/window-managers/wmii.nix
+++ b/nixos/modules/services/x11/window-managers/wmii.nix
@@ -8,7 +8,7 @@
 with lib;
 let
   cfg = config.services.xserver.windowManager.wmii;
-  wmii = pkgs.wmii_hg;
+  wmii = pkgs.wmii;
 in
 {
   options = {
