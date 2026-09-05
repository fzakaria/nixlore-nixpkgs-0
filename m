From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.blink-pairs: 0.6.0 -> 0.6.0-unstable-2026-09-04
Date: Sat, 05 Sep 2026 00:11:05 +0000
Message-ID: <560049.patch.7b5347a6a076@nixpkgs.nixlore.dev>
In-Reply-To: <560049@nixpkgs.nixlore.dev>
References: <560049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560049/commits/7b5347a6a0767f61cfe07d71cb8b6af4fc2df197
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/blink-pairs/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix
index be782ea40042..d8613a835cc2 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/blink-pairs/default.nix
@@ -9,13 +9,13 @@
   nix-update-script,
 }:
 let
-  version = "0.6.0";
+  version = "0.6.0-unstable-2026-09-04";
 
   src = fetchFromGitHub {
     owner = "Saghen";
     repo = "blink.pairs";
-    tag = "v${version}";
-    hash = "sha256-XWrsZAH0tIPyRjr3PnAS2QAGE3+1z00jdnsxkKG0qPE=";
+    rev = "21c2ac9164b36ae5e22f84a2dd0f02eaf107f8fe";
+    hash = "sha256-z+1CnzU/YGLTES2b/B+ELPAZ4+aeChJpgEA3Use94q0=";
   };
 
   blink-pairs-lib = rustPlatform.buildRustPackage {
@@ -72,7 +72,7 @@ vimUtils.buildVimPlugin {
   meta = {
     description = "Rainbow highlighting and intelligent auto-pairs for Neovim";
     homepage = "https://github.com/Saghen/blink.pairs";
-    changelog = "https://github.com/Saghen/blink.pairs/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/Saghen/blink.pairs/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       isabelroses
