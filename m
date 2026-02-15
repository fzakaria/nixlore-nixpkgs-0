From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] vimPlugins.nvim-treesitter: add figsoda to maintainers
Date: Sun, 15 Feb 2026 16:53:44 +0000
Message-ID: <490745.patch.1abebabc5153@nixpkgs.nixlore.dev>
In-Reply-To: <490745@nixpkgs.nixlore.dev>
References: <490745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490745/commits/1abebabc51534757ee03850622ab7ab28f161aa3
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b921c2778a1bd0c76b3cb7bcc7c6568c7c2b0ccb)
---
 .../editors/vim/plugins/nvim-treesitter/overrides.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 880ca3be7efb..96f4d8bfd69d 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -172,6 +172,6 @@ in
 
     (super.nvim-treesitter.meta or { }) // {
       license = lib.licenses.asl20;
-      maintainers = [ ];
+      maintainers = with lib.maintainers; [ figsoda ];
     };
 }
