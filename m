From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/25] vimPlugins.nvim-tree-lua: 1.19.0 -> 1.20.0
Date: Mon, 07 Dec 2026 17:51:43 +0000
Message-ID: <598848.patch.f64c35017768@nixpkgs.nixlore.dev>
In-Reply-To: <598848@nixpkgs.nixlore.dev>
References: <598848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598848/commits/f64c35017768d6b0e61e3c0f1abaa150871d9fd3
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nvim-tree/nvim-tree.lua/tree/v1.20.0
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 862d104f3748..5193f9e244a7 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -14057,12 +14057,12 @@ final: prev: {
 
   nvim-tree-lua = buildVimPlugin {
     pname = "nvim-tree.lua";
-    version = "1.19.0";
+    version = "1.20.0";
     src = fetchFromGitHub {
       owner = "nvim-tree";
       repo = "nvim-tree.lua";
-      tag = "v1.19.0";
-      hash = "sha256-GmB4Du5i1GY71eawiiX2TX15AGhciPal6903Vw7yMDQ=";
+      tag = "v1.20.0";
+      hash = "sha256-htMQXXNLDvU17DD4wFd0CgHiUIUaC6hCsehR+HIWgy4=";
     };
     meta.homepage = "https://github.com/nvim-tree/nvim-tree.lua/";
     meta.license = unfree;
