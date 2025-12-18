From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] vimPlugins.nvim-paredit: remove `nvim-treesitter` dependency
Date: Thu, 18 Dec 2025 21:52:03 +0000
Message-ID: <472194.patch.be599943b333@nixpkgs.nixlore.dev>
In-Reply-To: <472194@nixpkgs.nixlore.dev>
References: <472194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472194/commits/be599943b33325a27d678efe912dc46fe3e9917c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't depend on it
Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 432ee4299901..b4bf5819c1ac 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -2647,10 +2647,6 @@ assertNoAdditions {
     ];
   };
 
-  nvim-paredit = super.nvim-paredit.overrideAttrs {
-    dependencies = with self; [ nvim-treesitter ];
-  };
-
   nvim-rip-substitute = super.nvim-rip-substitute.overrideAttrs {
     buildInputs = [ ripgrep ];
   };
