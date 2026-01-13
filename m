From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.codediff-nvim: update meta.homepage
Date: Tue, 13 Jan 2026 05:16:12 +0000
Message-ID: <479571.patch.ee94599c7ba2@nixpkgs.nixlore.dev>
In-Reply-To: <479571@nixpkgs.nixlore.dev>
References: <479571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479571/commits/ee94599c7ba2253eb13a8a5a654f58507f70ceba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../editors/vim/plugins/non-generated/codediff-nvim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
index 9300a7577e1e..12577a31a20b 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
@@ -31,7 +31,7 @@ vimUtils.buildVimPlugin rec {
 
   meta = {
     description = "VSCode-style side-by-side diff rendering with two-tier highlighting (line + character level)";
-    homepage = "https://github.com/esmuellert/vscode-diff.nvim/";
+    homepage = "https://github.com/esmuellert/codediff.nvim/";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
   };
