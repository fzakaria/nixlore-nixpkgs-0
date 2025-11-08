From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-stationeers-ic10-syntax: 0-unstable-2025-10-09 -> 0-unstable-2025-11-02
Date: Sat, 08 Nov 2025 10:08:14 +0000
Message-ID: <459706.patch.deb8005a3432@nixpkgs.nixlore.dev>
In-Reply-To: <459706@nixpkgs.nixlore.dev>
References: <459706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459706/commits/deb8005a343261bf351b2f423e6fef83429f1418
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../non-generated/vim-stationeers-ic10-syntax/default.nix   | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vim-stationeers-ic10-syntax/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vim-stationeers-ic10-syntax/default.nix
index dc81b884361d..8d628bdd7767 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vim-stationeers-ic10-syntax/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vim-stationeers-ic10-syntax/default.nix
@@ -6,13 +6,13 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "vim-ic10";
-  version = "0-unstable-2025-10-09";
+  version = "0-unstable-2025-11-02";
 
   src = fetchFromGitLab {
     owner = "LittleMorph";
     repo = "vim-ic10";
-    rev = "7e9cb3bf91f692e26e899a6d513fcee7dd60bf72";
-    hash = "sha256-7mQ8PEbqQS4E8Kg6nU+uTj9Nyke80FEcLpmV46B7GFA=";
+    rev = "74446a16078ef4f3d2088136b32af939fb6bc2a4";
+    hash = "sha256-YCxrSB7eRQ54iZhpcsAR930Uccj+2ZyogpYGKbcSlys=";
   };
 
   passthru.updateScript = nix-update-script {
