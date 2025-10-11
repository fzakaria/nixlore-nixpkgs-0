From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-stationeers-ic10-syntax: 0-unstable-2025-01-08 -> 0-unstable-2025-10-09
Date: Sat, 11 Oct 2025 07:20:54 +0000
Message-ID: <450921.patch.4f28ff1b11f1@nixpkgs.nixlore.dev>
In-Reply-To: <450921@nixpkgs.nixlore.dev>
References: <450921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450921/commits/4f28ff1b11f114538632f2526332ff2784b747ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../non-generated/vim-stationeers-ic10-syntax/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-stationeers-ic10-syntax/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-stationeers-ic10-syntax/default.nix
index e78ad5e630f9..dc81b884361d 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vim-stationeers-ic10-syntax/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vim-stationeers-ic10-syntax/default.nix
@@ -6,13 +6,13 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "vim-ic10";
-  version = "0-unstable-2025-01-08";
+  version = "0-unstable-2025-10-09";
 
   src = fetchFromGitLab {
     owner = "LittleMorph";
     repo = "vim-ic10";
-    rev = "7c1f13b198cfe122fb52f6abfb8dc95d5ca51013";
-    hash = "sha256-4Q1JiDA7PBUWNBNfCIZC6nImhe2FJzOqrslHazAOs18=";
+    rev = "7e9cb3bf91f692e26e899a6d513fcee7dd60bf72";
+    hash = "sha256-7mQ8PEbqQS4E8Kg6nU+uTj9Nyke80FEcLpmV46B7GFA=";
   };
 
   passthru.updateScript = nix-update-script {
