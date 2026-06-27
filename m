From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] doc/neovim: correct configuration overrides example
Date: Sat, 27 Jun 2026 02:23:04 +0000
Message-ID: <535886.patch.46689fa74ac2@nixpkgs.nixlore.dev>
In-Reply-To: <535886@nixpkgs.nixlore.dev>
References: <535886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535886/commits/46689fa74ac215e6b307a18016566c3165ecc339
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct configuration overrides example to use neovim.override instead of overrideAttrs.
---
 doc/languages-frameworks/neovim.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
index 248281961120..cc16860b1a02 100644
--- a/doc/languages-frameworks/neovim.section.md
+++ b/doc/languages-frameworks/neovim.section.md
@@ -104,9 +104,9 @@ wrapNeovimUnstable neovim-unwrapped {
 You can explore the configuration with `nix repl` to discover these options and
 override them. For instance:
 ```nix
-neovim.overrideAttrs (oldAttrs: {
+neovim.override {
   autowrapRuntimeDeps = false;
-})
+}
 ```
 
 ## Specificities for some plugins {#neovim-plugin-specificities}
