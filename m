From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/fish: cleanup some extraneous newlines
Date: Wed, 12 Nov 2025 06:04:45 +0000
Message-ID: <460855.patch.6aded38a2e82@nixpkgs.nixlore.dev>
In-Reply-To: <460855@nixpkgs.nixlore.dev>
References: <460855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460855/commits/6aded38a2e825ffb8cb205cdddb9d7d919e1b446
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 77131b159615..38bbd7710669 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -6,7 +6,6 @@
 }:
 
 let
-
   cfge = config.environment;
 
   cfg = config.programs.fish;
@@ -54,13 +53,9 @@ let
     } "babelfish < ${path} > $out;";
 
 in
-
 {
-
   options = {
-
     programs.fish = {
-
       enable = lib.mkOption {
         default = false;
         description = ''
@@ -161,13 +156,10 @@ in
         '';
         type = lib.types.lines;
       };
-
     };
-
   };
 
   config = lib.mkIf cfg.enable {
-
     programs.fish.shellAliases = lib.mapAttrs (name: lib.mkDefault) cfge.shellAliases;
 
     # Required for man completions
