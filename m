From: "Jonathan A. Sternberg" <jonathan.sternberg@docker.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nvim-dap-docker: init at 0.2.0-unstable-2026-04-15
Date: Wed, 15 Apr 2026 20:04:06 +0000
Message-ID: <510399.patch.d1a410f65d18@nixpkgs.nixlore.dev>
In-Reply-To: <510399@nixpkgs.nixlore.dev>
References: <510399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510399/commits/d1a410f65d18de00534f69d76d1c3d7d95204b7c
X-GitHub-Login: jsternberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/docker/nvim-dap-docker
---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 2 files changed, 14 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ff0ab4fbc83e..3829847b7fcc 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -11350,6 +11350,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  nvim-dap-docker = buildVimPlugin {
+    pname = "nvim-dap-docker";
+    version = "0.2.0-unstable-2026-04-15";
+    src = fetchFromGitHub {
+      owner = "docker";
+      repo = "nvim-dap-docker";
+      rev = "a7a6d22b786bff09c382d721d2d065fdd64a58ee";
+      hash = "sha256-5uHdDTVdfdJk6WLM6gvVDgEndFkP9SmqrqhHzaalH/k=";
+    };
+    meta.homepage = "https://github.com/docker/nvim-dap-docker/";
+    meta.hydraPlatforms = [ ];
+  };
+
   nvim-dap-go = buildVimPlugin {
     pname = "nvim-dap-go";
     version = "0-unstable-2025-07-11";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 0e25e5f7fb0a..7071d3283875 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -872,6 +872,7 @@ https://github.com/andythigpen/nvim-coverage/,HEAD,
 https://github.com/ya2s/nvim-cursorline/,,
 https://codeberg.org/mfussenegger/nvim-dap/,,
 https://github.com/jedrzejboczar/nvim-dap-cortex-debug/,HEAD,
+https://github.com/docker/nvim-dap-docker/,HEAD,
 https://github.com/leoluz/nvim-dap-go/,HEAD,
 https://github.com/julianolf/nvim-dap-lldb/,HEAD,
 https://codeberg.org/mfussenegger/nvim-dap-python/,HEAD,
