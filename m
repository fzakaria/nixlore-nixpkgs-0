From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] vimPlugins.atlas-nvim: 0.8.17 -> 0.8.18
Date: Mon, 23 Nov 2026 10:46:24 +0000
Message-ID: <592074.patch.8d77e8ef247c@nixpkgs.nixlore.dev>
In-Reply-To: <592074@nixpkgs.nixlore.dev>
References: <592074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592074/commits/8d77e8ef247c86cb5f3cf1ad3bf91c304418a8fd
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/emrearmagan/atlas.nvim/releases/tag/0.8.18
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 65d955dc53c3..45df6939eb67 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1289,12 +1289,12 @@ final: prev: {
 
   atlas-nvim = buildVimPlugin {
     pname = "atlas.nvim";
-    version = "0.8.17";
+    version = "0.8.18";
     src = fetchFromGitHub {
       owner = "emrearmagan";
       repo = "atlas.nvim";
-      tag = "0.8.17";
-      hash = "sha256-xAfzitwvuOAVETperPwAbGJh9uokmy17eBcNZ7uuXr0=";
+      tag = "0.8.18";
+      hash = "sha256-hgjmQDp2Pp0At4pI4Mhrsrb0kBkrfg5NKweXcf+uOVs=";
     };
     meta.homepage = "https://github.com/emrearmagan/atlas.nvim/";
     meta.license = getLicenseFromSpdxId "MIT";
