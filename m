From: "AndrewBastin" <AndrewBastin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.amp-nvim: init at 2025-10-01
Date: Thu, 02 Oct 2025 17:39:47 +0000
Message-ID: <448041.patch.e300bb3fa0b4@nixpkgs.nixlore.dev>
In-Reply-To: <448041@nixpkgs.nixlore.dev>
References: <448041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448041/commits/e300bb3fa0b4452b38b265ee4a581a339c58dbe2
X-GitHub-Login: AndrewBastin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 90d1b9687846..848759a3c57c 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -802,6 +802,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  amp-nvim = buildVimPlugin {
+    pname = "amp.nvim";
+    version = "2025-10-01";
+    src = fetchFromGitHub {
+      owner = "sourcegraph";
+      repo = "amp.nvim";
+      rev = "ceeed031e70966492a01a33774b48652ba3f1043";
+      sha256 = "1n6d8nbakyg6yiq8mhhrvmsp9z0zb8cb67820jsg3wl6vqd1vwv5";
+    };
+    meta.homepage = "https://github.com/sourcegraph/amp.nvim/";
+    meta.hydraPlatforms = [ ];
+  };
+
   animation-nvim = buildVimPlugin {
     pname = "animation.nvim";
     version = "2022-09-18";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 9f10a2b1b71b..ba20566ef954 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -60,6 +60,7 @@ https://github.com/dense-analysis/ale/,,
 https://github.com/vim-scripts/align/,,
 https://github.com/Vonr/align.nvim/,HEAD,
 https://github.com/goolord/alpha-nvim/,HEAD,
+https://github.com/sourcegraph/amp.nvim/,HEAD,
 https://github.com/anuvyklack/animation.nvim/,HEAD,
 https://github.com/Olical/aniseed/,,
 https://github.com/pearofducks/ansible-vim/,,
