From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] zellijPlugins: update skipped plugins list
Date: Wed, 27 May 2026 19:49:36 +0000
Message-ID: <524984.patch.5e9f6a2a0faf@nixpkgs.nixlore.dev>
In-Reply-To: <524984@nixpkgs.nixlore.dev>
References: <524984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524984/commits/5e9f6a2a0faffad8e2de127a3a2d2ef08194878b
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zellij/plugins/README.md | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zellij/plugins/README.md b/pkgs/by-name/ze/zellij/plugins/README.md
index bf643ce98969..e34234a47b4e 100644
--- a/pkgs/by-name/ze/zellij/plugins/README.md
+++ b/pkgs/by-name/ze/zellij/plugins/README.md
@@ -5,11 +5,13 @@ develop plugins in many different languages. Currently, nixpkgs focuses only on
 Rust plugins (the majority of them).
 
 Most of the plugins were generated using `nix-init` on [awesome-zellij].
-Excluded plugins from that list (should be packaged later anyway):
+Excluded plugins from that list (should be packaged later anyway, contributions
+are welcome):
 
 - [bar-theme-config](https://github.com/allisonhere/zellij-bar-theme-config): not a plugin, but a separate application
 - [fzf-zellij](https://github.com/k-kuroguro/fzf-zellij): [closed source](https://github.com/k-kuroguro/fzf-zellij/issues/1)
 - [gitpod-zellij](https://github.com/ona-samples/gitpod.zellij): not a plugin, but a separate application?
+- [neolij.nvim](https://github.com/y2w8/neolij.nvim): written in Lua
 - [opencode-zellij-namer](https://github.com/24601/opencode-zellij-namer): written in TypeScript, not Rust
 - [theme-configurator](https://rosmur.github.io/zellij-theme-configurator/): not a plugin, but a separate application
 - [yazelix](https://github.com/luccahuguet/yazelix): written in Nushell
@@ -17,13 +19,15 @@ Excluded plugins from that list (should be packaged later anyway):
 - [zellij-load](https://github.com/Christian-Prather/zellij-load): has daemon, so that needs to be packaged too
 - [zellij-vscode-toolkit](https://github.com/atoolz/zellij-vscode-toolkit): not a plugin, but a VSCode plugin
 - [zellix](https://github.com/EmeraldPandaTurtle/zellix): written in Nushell
+- [zj-docker](https://github.com/dj95/zj-docker): plugin is broken, see https://github.com/dj95/zj-docker/issues/4
 - [zj-quit](https://github.com/cristiand391/zj-quit): archived
 - [zj-status-bar](https://github.com/cristiand391/zj-status-bar): archived
 - [zrw](https://github.com/ivoronin/zrw): written in Go
 
-Contributions are welcome!
+Other plugins were deleted because they had less than 50 stars and unless
+someone requests it, they won't be packaged.
 
-[awesome-zellij]: https://github.com/zellij-org/awesome-zellij/blob/95fce2c02a2dcca33e4972eed3eba64d516693c9/README.md
+[awesome-zellij]: https://github.com/zellij-org/awesome-zellij/blob/b066d3ed708963ea1c34ea2b1bf27b9cf04bd4c7/README.md
 
 ## Specifying runtime dependencies
 
