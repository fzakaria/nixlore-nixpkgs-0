From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] vimPlugins.himalaya-vim: rename to himalaya-vim9
Date: Fri, 02 Oct 2026 04:44:00 +0000
Message-ID: <569290.patch.09c5879f4192@nixpkgs.nixlore.dev>
In-Reply-To: <569290@nixpkgs.nixlore.dev>
References: <569290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569290/commits/09c5879f41928c6375b46f984eb03226d9667f14
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/deprecated.json            |  4 ++++
 .../applications/editors/vim/plugins/generated.nix | 14 +++++++-------
 .../applications/editors/vim/plugins/overrides.nix |  2 +-
 .../editors/vim/plugins/vim-plugin-names           |  2 +-
 4 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index 4af18da693a7..d07d26842a62 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -259,6 +259,10 @@
         "date": "2026-02-04",
         "new": "vim-hier"
     },
+    "himalaya-vim": {
+        "date": "2026-10-01",
+        "new": "himalaya-vim9"
+    },
     "hlint-refactor": {
         "date": "2026-02-04",
         "new": "hlint-refactor-vim"
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 8ca5ce88611a..32f4bffa40da 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -7549,16 +7549,16 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  himalaya-vim = buildVimPlugin {
-    pname = "himalaya-vim";
-    version = "0-unstable-2026-02-24";
+  himalaya-vim9 = buildVimPlugin {
+    pname = "himalaya-vim9";
+    version = "0-unstable-2026-09-28";
     src = fetchFromGitHub {
       owner = "pimalaya";
-      repo = "himalaya-vim";
-      rev = "978f2b463c4ece28f5e1457029d399638e439704";
-      hash = "sha256-mm7fU/xnKzUfIvJN7tQfIRswWood7HPAmuD9PZUEN6I=";
+      repo = "himalaya-vim9";
+      rev = "c85636dcebbb8060599ff1f94ba18c99f6a3a677";
+      hash = "sha256-DJ8rsMHBPG8gvq/88kEWm/iQ5khyenoh4MwGq48/s08=";
     };
-    meta.homepage = "https://github.com/pimalaya/himalaya-vim/";
+    meta.homepage = "https://github.com/pimalaya/himalaya-vim9/";
     meta.license = getLicenseFromSpdxId "MIT";
     meta.hydraPlatforms = [ ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 5de3dd3d59fa..31e81b902aaf 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1841,7 +1841,7 @@ assertNoAdditions {
     runtimeDeps = [ xxd ];
   };
 
-  himalaya-vim = super.himalaya-vim.overrideAttrs {
+  himalaya-vim9 = super.himalaya-vim9.overrideAttrs {
     buildInputs = [ himalaya ];
     # Optional integrations
     checkInputs = with self; [
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 1437d8e4dbfc..dbed87ba4edd 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -537,7 +537,7 @@ https://github.com/lmilojevicc/herdr-splits.nvim/,,
 https://github.com/RaafatTurki/hex.nvim/,,
 https://github.com/Yggdroot/hiPairs/,,
 https://github.com/tzachar/highlight-undo.nvim/,,
-https://github.com/pimalaya/himalaya-vim/,,
+https://github.com/pimalaya/himalaya-vim9/,,
 https://github.com/m-demare/hlargs.nvim/,,
 https://github.com/shellRaining/hlchunk.nvim/,,
 https://github.com/mpickering/hlint-refactor-vim/,,
