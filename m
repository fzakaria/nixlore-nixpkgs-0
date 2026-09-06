From: "AngyySB" <johe261@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-be-better: init at 0-unstable-2025-06-21
Date: Sun, 06 Sep 2026 09:58:09 +0000
Message-ID: <560486.patch.ba755b3e6bc9@nixpkgs.nixlore.dev>
In-Reply-To: <560486@nixpkgs.nixlore.dev>
References: <560486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560486/commits/ba755b3e6bc93fd9c7342eeaf5021017189b662f
X-GitHub-Login: AngyySB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/szymonwilczek/vim-be-better
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index a88913521d94..061506e170f6 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -19792,6 +19792,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  vim-be-better = buildVimPlugin {
+    pname = "vim-be-better";
+    version = "0-unstable-2025-06-21";
+    src = fetchFromGitHub {
+      owner = "szymonwilczek";
+      repo = "vim-be-better";
+      rev = "60e0214598d9d0bac8253e8b53a72eace4af92d3";
+      hash = "sha256-bbIhh5A1135UVMdQxUVMEHlqf1tCSbDP8QYQGg/OMa0=";
+    };
+    meta.homepage = "https://github.com/szymonwilczek/vim-be-better/";
+    meta.license = unfree;
+    meta.hydraPlatforms = [ ];
+  };
+
   vim-be-good = buildVimPlugin {
     pname = "vim-be-good";
     version = "0-unstable-2024-12-05";
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 21811735b7b7..92f1696b4f7d 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1411,6 +1411,7 @@ https://github.com/jenterkin/vim-autosource/,,
 https://github.com/gioele/vim-autoswap/,,
 https://github.com/bazelbuild/vim-bazel/,,
 https://github.com/moll/vim-bbye/,,
+https://github.com/szymonwilczek/vim-be-better/,,
 https://github.com/ThePrimeagen/vim-be-good/,,
 https://github.com/nathangrigg/vim-beancount/,,
 https://github.com/sheoak/vim-bepoptimist/,,
