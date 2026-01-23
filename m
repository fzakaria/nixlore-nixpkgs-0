From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimPlugins.evergarden-nvim: add missing vim-plugin-names entry, fix meta.homepage
Date: Fri, 23 Jan 2026 21:02:42 +0000
Message-ID: <483179.patch.2570eb0ccc04@nixpkgs.nixlore.dev>
In-Reply-To: <483179@nixpkgs.nixlore.dev>
References: <483179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483179/commits/2570eb0ccc04bf708a8a0438f3546ae40e4a507a
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix    | 4 ++--
 pkgs/applications/editors/vim/plugins/vim-plugin-names | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 320ef4b52cee..0660aa87a57e 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5073,14 +5073,14 @@ final: prev: {
   };
 
   evergarden-nvim = buildVimPlugin {
-    pname = "nvim";
+    pname = "evergarden-nvim";
     version = "0-unstable-2026-01-11";
     src = fetchgit {
       url = "https://codeberg.org/evergarden/nvim";
       rev = "124f7d142ed328fe413888b10ae39d94ee695560";
       hash = "sha256-TeWsXdiCbNCFWMgCixDIu2yQ7R8uTWVScben6rOPsx8=";
     };
-    meta.homepage = "https://codeberg.org/everviolet/nvim";
+    meta.homepage = "https://codeberg.org/evergarden/nvim";
     meta.hydraPlatforms = [ ];
   };
 
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 860f580027f6..f3dee2b2b75a 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -388,6 +388,7 @@ https://github.com/ovk/endec.nvim/,HEAD,
 https://github.com/vim-scripts/errormarker.vim/,,
 https://github.com/hachy/eva01.vim/,,
 https://github.com/sainnhe/everforest/,,
+https://codeberg.org/evergarden/nvim,HEAD,evergarden-nvim
 https://github.com/google/executor.nvim/,HEAD,
 https://github.com/jinh0/eyeliner.nvim/,HEAD,
 https://github.com/fenetikm/falcon/,,
