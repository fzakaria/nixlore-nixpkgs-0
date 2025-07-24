From: "Adam J. Butler" <85082674+adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Update nixos/modules/services/misc/automatic-ripping-machine.nix
Date: Thu, 24 Jul 2025 04:00:34 +0000
Message-ID: <427952.patch.795370a2ef61@nixpkgs.nixlore.dev>
In-Reply-To: <427952@nixpkgs.nixlore.dev>
References: <427952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427952/commits/795370a2ef61f3e88cb278c7dbe6e41a5fe0a0a0
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 .../services/misc/automatic-ripping-machine.nix        | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/automatic-ripping-machine.nix b/nixos/modules/services/misc/automatic-ripping-machine.nix
index 094561678b3b..fc4c22423e97 100644
--- a/nixos/modules/services/misc/automatic-ripping-machine.nix
+++ b/nixos/modules/services/misc/automatic-ripping-machine.nix
@@ -29,15 +29,11 @@ in {
 
   #### Module Options ####
   options.services.arm = {
-    enable = mkOption {
-      type = types.bool;
-      default = false;
-      description = ''
-        Whether to enable the Automatic Ripping Machine (ARM) service.
+    enable = mkEnableOption ''
+        the Automatic Ripping Machine (ARM) service.
         When enabled, a service will run to monitor optical drives and a web UI 
-        will be available for interaction.
+        will be available for interaction
       '';
-    };
 
     package = mkOption {
       type = types.package;
