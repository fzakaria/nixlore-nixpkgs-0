From: "Thomas Gauthier" <thomas.gauthier.1@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.range-highlight-nvim: unused dependency
Date: Sat, 29 Aug 2026 19:09:49 +0000
Message-ID: <557790.patch.6b0f1a114d27@nixpkgs.nixlore.dev>
In-Reply-To: <557790@nixpkgs.nixlore.dev>
References: <557790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557790/commits/6b0f1a114d27b54916fed9d0f8f75ccf7af29a35
X-GitHub-Login: xdguser1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Thomas Gauthier <thomas.gauthier.1@tuta.com>
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 3e0037cad3a4..57a5253d4b65 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3982,10 +3982,6 @@ assertNoAdditions {
     };
   });
 
-  range-highlight-nvim = super.range-highlight-nvim.overrideAttrs {
-    dependencies = [ self.cmd-parser-nvim ];
-  };
-
   ranger-nvim = super.ranger-nvim.overrideAttrs {
     runtimeDeps = [
       ranger
