From: "Manuel Transfeld" <auipga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorcode-nvim: Update homepage link
Date: Wed, 03 Dec 2025 13:19:36 +0000
Message-ID: <467485.patch.9cd8deba415c@nixpkgs.nixlore.dev>
In-Reply-To: <467485@nixpkgs.nixlore.dev>
References: <467485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467485/commits/9cd8deba415cd5defc4c99aff4e3ab90b1d6c8c5
X-GitHub-Login: auipga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/vectorcode-nvim/default.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix
index e928846098f7..d4d638c150e1 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/vectorcode-nvim/default.nix
@@ -33,7 +33,7 @@ vimUtils.buildVimPlugin {
 
   meta = {
     description = "Index and navigate your code repository using vectorcode";
-    homepage = "https://github.com/Davidyz/VectorCode/blob/main/docs/neovim.md";
+    homepage = "https://github.com/Davidyz/VectorCode/blob/main/docs/neovim/README.md";
     inherit (vectorcode.meta) changelog license;
     maintainers = with lib.maintainers; [ sarahec ];
   };
