From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/auto-upgrade: set system.autoUpgrade.dates default value to 04:44
Date: Tue, 07 Oct 2025 18:05:11 +0000
Message-ID: <449587.patch.6f73c5e6471c@nixpkgs.nixlore.dev>
In-Reply-To: <449587@nixpkgs.nixlore.dev>
References: <449587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449587/commits/6f73c5e6471cfdb9e1a2102fc8b3fb197ca47486
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set the system.autoUpgrade.dates default value to 04:44 to reduce
schedule collisions and because it looks cooler.

Fixes: 43c47560906f ("Add auto update feature")
---
 nixos/modules/tasks/auto-upgrade.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 4effda9ef4cd..6c1c18305b90 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -92,7 +92,7 @@ in
 
       dates = lib.mkOption {
         type = lib.types.str;
-        default = "04:40";
+        default = "04:44";
         example = "daily";
         description = ''
           How often or when upgrade occurs. For most desktop and server systems
