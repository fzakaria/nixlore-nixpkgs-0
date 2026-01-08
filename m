From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xpad-noone: fix enable option casing
Date: Thu, 08 Jan 2026 23:31:09 +0000
Message-ID: <478228.patch.ac2a57311a69@nixpkgs.nixlore.dev>
In-Reply-To: <478228@nixpkgs.nixlore.dev>
References: <478228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478228/commits/ac2a57311a69bf40861741e0928859e875a4293b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/xpad-noone.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/xpad-noone.nix b/nixos/modules/hardware/xpad-noone.nix
index b229f4fb4b27..7b33d7b1c8b0 100644
--- a/nixos/modules/hardware/xpad-noone.nix
+++ b/nixos/modules/hardware/xpad-noone.nix
@@ -9,7 +9,7 @@ let
 in
 {
   options.hardware.xpad-noone = {
-    enable = lib.mkEnableOption "The Xpad driver from the Linux kernel with support for Xbox One controllers removed";
+    enable = lib.mkEnableOption "the Xpad driver from the Linux kernel with support for Xbox One controllers removed";
   };
 
   config = lib.mkIf cfg.enable {
