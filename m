From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc/vim: fix dead link given to definition of `vimUtils.makeCustomizable`
Date: Thu, 04 Dec 2025 19:43:01 +0000
Message-ID: <467906.patch.db1749e1a26b@nixpkgs.nixlore.dev>
In-Reply-To: <467906@nixpkgs.nixlore.dev>
References: <467906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467906/commits/db1749e1a26b1ccc050ea9f44ee69b17a4d28bd0
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/vim.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index d884b5f23a7c..83fd8ada2608 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -35,7 +35,7 @@ vim-full.customize {
 
 This configuration is used when Vim is invoked with the command specified as name, in this case `vim-with-plugins`.
 You can also omit `name` to customize Vim itself. See the
-[definition of `vimUtils.makeCustomizable`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/vim-utils.nix#L408)
+[definition of `vimUtils.makeCustomizable`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix#L316)
 for all supported options.
 
 
