From: "Tristan McLeay" <tmcl@tmcl.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix link to vimUtils.makeCustomizable
Date: Mon, 02 Feb 2026 01:59:00 +0000
Message-ID: <486126.patch.001f0306743e@nixpkgs.nixlore.dev>
In-Reply-To: <486126@nixpkgs.nixlore.dev>
References: <486126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486126/commits/001f0306743e24d78aceaf8a53ab7f573bf5a91f
X-GitHub-Login: tmcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated link to vimUtils.makeCustomizable documentation.
---
 doc/languages-frameworks/vim.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
index d884b5f23a7c..3dc86d965317 100644
--- a/doc/languages-frameworks/vim.section.md
+++ b/doc/languages-frameworks/vim.section.md
@@ -35,7 +35,7 @@ vim-full.customize {
 
 This configuration is used when Vim is invoked with the command specified as name, in this case `vim-with-plugins`.
 You can also omit `name` to customize Vim itself. See the
-[definition of `vimUtils.makeCustomizable`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/vim-utils.nix#L408)
+[definition of `vimUtils.makeCustomizable`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix#L339)
 for all supported options.
 
 
