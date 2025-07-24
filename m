From: "Adam J. Butler" <85082674+adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Update nixos/modules/services/misc/automatic-ripping-machine.nix
Date: Thu, 24 Jul 2025 04:00:35 +0000
Message-ID: <427952.patch.28a48526b581@nixpkgs.nixlore.dev>
In-Reply-To: <427952@nixpkgs.nixlore.dev>
References: <427952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427952/commits/28a48526b5815496eb2c6061e827ab4c2b87f98b
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 nixos/modules/services/misc/automatic-ripping-machine.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/automatic-ripping-machine.nix b/nixos/modules/services/misc/automatic-ripping-machine.nix
index fc4c22423e97..e93c3c17f54a 100644
--- a/nixos/modules/services/misc/automatic-ripping-machine.nix
+++ b/nixos/modules/services/misc/automatic-ripping-machine.nix
@@ -35,11 +35,7 @@ in {
         will be available for interaction
       '';
 
-    package = mkOption {
-      type = types.package;
-      default = pkgs.automatic-ripping-machine;
-      description = "Which ARM package to use (override for testing or different version).";
-    };
+    package = mkPackageOption pkgs "automatic-ripping-machine" { };
 
     extraPythonPackages = mkOption {
       type = types.listOf types.package;
