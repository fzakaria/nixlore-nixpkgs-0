From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.mini-cmdline: init at 2025-12-07
Date: Sun, 07 Dec 2025 18:06:10 +0000
Message-ID: <468741.patch.a078496659d5@nixpkgs.nixlore.dev>
In-Reply-To: <468741@nixpkgs.nixlore.dev>
References: <468741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468741/commits/a078496659d5c702b0b39d793f4f62f56a1a7cf4
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 11a2d838cabd..6261d7f96c34 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -8563,6 +8563,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  mini-cmdline = buildVimPlugin {
+    pname = "mini.cmdline";
+    version = "2025-12-07";
+    src = fetchFromGitHub {
+      owner = "nvim-mini";
+      repo = "mini.cmdline";
+      rev = "c96216461df3b02abca31a0e360847750357137a";
+      sha256 = "0mn5fj81i7393w639cfbm9hz01l6rvnc1as4nlyx2nikml1jkzqy";
+    };
+    meta.homepage = "https://github.com/nvim-mini/mini.cmdline/";
+    meta.hydraPlatforms = [ ];
+  };
+
   mini-colors = buildVimPlugin {
     pname = "mini.colors";
     version = "2025-11-03";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index b2a691979686..afc3e554f19b 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -658,6 +658,7 @@ https://github.com/nvim-mini/mini.basics/,HEAD,
 https://github.com/nvim-mini/mini.bracketed/,HEAD,
 https://github.com/nvim-mini/mini.bufremove/,HEAD,
 https://github.com/nvim-mini/mini.clue/,HEAD,
+https://github.com/nvim-mini/mini.cmdline/,HEAD,
 https://github.com/nvim-mini/mini.colors/,HEAD,
 https://github.com/nvim-mini/mini.comment/,HEAD,
 https://github.com/nvim-mini/mini.completion/,HEAD,
