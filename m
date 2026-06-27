From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] doc/neovim: fix formatting
Date: Sat, 27 Jun 2026 02:23:08 +0000
Message-ID: <535886.patch.a47702c9dfe8@nixpkgs.nixlore.dev>
In-Reply-To: <535886@nixpkgs.nixlore.dev>
References: <535886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535886/commits/a47702c9dfe87c27e5db1342fcea846a635dcd20
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran nixfmt and saw untouched section that needed formatting.
---
 doc/languages-frameworks/neovim.section.md | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
index ba258267352a..78e9bf714013 100644
--- a/doc/languages-frameworks/neovim.section.md
+++ b/doc/languages-frameworks/neovim.section.md
@@ -101,7 +101,10 @@ wrapNeovimUnstable neovim-unwrapped {
         })
       '';
     }
-    (nvim-treesitter.withPlugins (p: [ p.nix p.python ]))
+    (nvim-treesitter.withPlugins (p: [
+      p.nix
+      p.python
+    ]))
     hex-nvim
   ];
   extraLuaPackages = lp: [ lp.mpack ];
