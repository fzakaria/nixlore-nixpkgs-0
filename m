From: "dot-file" <Random145@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/ly: reformat
Date: Thu, 25 Sep 2025 18:39:20 +0000
Message-ID: <446119.patch.a0fd4f4de883@nixpkgs.nixlore.dev>
In-Reply-To: <446119@nixpkgs.nixlore.dev>
References: <446119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446119/commits/a0fd4f4de8834d6b240fe4bc32a07e97b55b2f48
X-GitHub-Login: dot-file
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/display-managers/ly.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 07e3dd25dd5b..d9505c440a43 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -65,9 +65,7 @@ in
       package = mkPackageOption pkgs [ "ly" ] { };
 
       settings = mkOption {
-        type =
-          with lib.types;
-          attrsOf iniFmt.lib.types.atom;
+        type = with lib.types; attrsOf iniFmt.lib.types.atom;
         default = { };
         example = {
           load = false;
