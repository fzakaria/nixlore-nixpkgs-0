From: "sia" <sia@nixos>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vimPlugins.code-helper-nvim: init at 0-unstable-2026-10-04
Date: Sun, 04 Oct 2026 04:11:34 +0000
Message-ID: <570050.patch.a09cb142e553@nixpkgs.nixlore.dev>
In-Reply-To: <570050@nixpkgs.nixlore.dev>
References: <570050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570050/commits/a09cb142e553d21df68f135bedaaa6c29d8864be
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/sergioia-dev/code-helper-nvim

Assisted-by: Pi 0.86.1 (deepseek-flash)
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 24d88fd3e4f8..ae106d4c359c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -3567,6 +3567,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  code-helper-nvim = buildVimPlugin {
+    pname = "code-helper-nvim";
+    version = "0-unstable-2026-10-04";
+    src = fetchFromGitHub {
+      owner = "sergioia-dev";
+      repo = "code-helper-nvim";
+      rev = "318856be95cafd863c7a1983a1b7381c6454b906";
+      hash = "sha256-OHrZiroVLJEmUKIzuw8l59Ql3Xmv8rImrqtGof9DiUM=";
+    };
+    meta.homepage = "https://github.com/sergioia-dev/code-helper-nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   codecompanion-history-nvim = buildVimPlugin {
     pname = "codecompanion-history.nvim";
     version = "0-unstable-2026-01-22";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index f34a5d4a7177..df6b7cf01803 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -253,6 +253,7 @@ https://github.com/iamcco/coc-tailwindcss/,,
 https://github.com/neoclide/coc.nvim/,release,
 https://github.com/ahf/cocci-syntax/,,
 https://github.com/manicmaniac/coconut.vim/,,
+https://github.com/sergioia-dev/code-helper-nvim/,,
 https://github.com/ravitemer/codecompanion-history.nvim/,,
 https://github.com/franco-ruggeri/codecompanion-lualine.nvim/,,
 https://github.com/franco-ruggeri/codecompanion-spinner.nvim/,,
