From: "vaascoo" <vaascoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.referencer-nvim: init at 2025-09-19
Date: Mon, 22 Sep 2025 00:55:58 +0000
Message-ID: <445107.patch.b1af7d40901c@nixpkgs.nixlore.dev>
In-Reply-To: <445107@nixpkgs.nixlore.dev>
References: <445107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445107/commits/b1af7d40901c71146afcde8aef582d238eaa8914
X-GitHub-Login: vaascoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ae1974398da2..f353bbf7e110 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -13184,6 +13184,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  referencer-nvim = buildVimPlugin {
+    pname = "referencer.nvim";
+    version = "2025-09-19";
+    src = fetchFromGitHub {
+      owner = "romus204";
+      repo = "referencer.nvim";
+      rev = "9348bf5761a4ffa762285737a36e05bf1846eb8a";
+      sha256 = "0xjhsxv845lf5y03i6haiq94qkakzw8yb2sw7vsc4z5iqj4lpiqf";
+    };
+    meta.homepage = "https://github.com/romus204/referencer.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   refjump-nvim = buildVimPlugin {
     pname = "refjump.nvim";
     version = "2025-04-04";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 626164676424..9c4def9bd463 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1012,6 +1012,7 @@ https://github.com/rafaqz/ranger.vim/,,
 https://github.com/vim-scripts/rcshell.vim/,,
 https://github.com/ryvnf/readline.vim/,,
 https://github.com/theprimeagen/refactoring.nvim/,,
+https://github.com/romus204/referencer.nvim/,HEAD,
 https://github.com/mawkler/refjump.nvim/,HEAD,
 https://github.com/tversteeg/registers.nvim/,,
 https://github.com/vladdoster/remember.nvim/,,
