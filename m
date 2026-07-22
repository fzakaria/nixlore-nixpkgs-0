From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/corefreq: fix mkEnableOption description
Date: Wed, 22 Jul 2026 17:44:16 +0000
Message-ID: <544621.patch.42586aaeb2cd@nixpkgs.nixlore.dev>
In-Reply-To: <544621@nixpkgs.nixlore.dev>
References: <544621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544621/commits/42586aaeb2cdffb6c9023c5766b6874b1e4bc0df
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/corefreq.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/corefreq.nix b/nixos/modules/programs/corefreq.nix
index c656b4a13da1..b062ca22aa5e 100644
--- a/nixos/modules/programs/corefreq.nix
+++ b/nixos/modules/programs/corefreq.nix
@@ -12,7 +12,7 @@ in
 {
   options = {
     programs.corefreq = {
-      enable = lib.mkEnableOption "Whether to enable the corefreq daemon and kernel module";
+      enable = lib.mkEnableOption "the corefreq daemon and kernel module";
 
       package = lib.mkOption {
         type = lib.types.package;
