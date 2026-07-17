From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.difftastic-nvim: 0.0.9 -> 0.1.1
Date: Fri, 17 Jul 2026 21:13:36 +0000
Message-ID: <543055.patch.e71890899c8e@nixpkgs.nixlore.dev>
In-Reply-To: <543055@nixpkgs.nixlore.dev>
References: <543055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543055/commits/e71890899c8e2ef04f16de904de593ac95d18112
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/difftastic-nvim/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix
index f6b056b1391d..d0a60f181f78 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix
@@ -8,7 +8,7 @@
   fetchFromGitHub,
 }:
 let
-  version = "0.0.9";
+  version = "0.1.1";
   src = fetchFromGitHub {
     owner = "clabby";
     repo = "difftastic.nvim";
