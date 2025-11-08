From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.cmp-async-path: 0-unstable-2025-04-13 -> 0-unstable-2025-11-04
Date: Sat, 08 Nov 2025 19:13:28 +0000
Message-ID: <459843.patch.bd76d34694d8@nixpkgs.nixlore.dev>
In-Reply-To: <459843@nixpkgs.nixlore.dev>
References: <459843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459843/commits/bd76d34694d80430a3bd1026e2b6f5be368fa95e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/cmp-async-path/default.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix
index 89a6d7e91767..ff7883e7b4b4 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/cmp-async-path/default.nix
@@ -7,14 +7,14 @@
 }:
 vimUtils.buildVimPlugin {
   pname = "cmp-async-path";
-  version = "0-unstable-2025-04-13";
+  version = "0-unstable-2025-11-04";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "FelipeLema";
     repo = "cmp-async-path";
-    rev = "0ed1492f59e730c366d261a5ad822fa37e44c325";
-    hash = "sha256-J1Iw7yNfvWq7Jul25Eyx4qk9lSiLpZt4TRvTYi1DXtk=";
+    rev = "b8aade3a0626f2bc1d3cd79affcd7da9f47f7ab1";
+    hash = "sha256-gaK2aemMX4fzH85idIPuVZ1+ay5vCNqgxU15J4Jz5wU=";
   };
 
   checkInputs = [ vimPlugins.nvim-cmp ];
