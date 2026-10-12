From: "Otavio Salvador" <otavio@ossystems.com.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] doc/release-notes: mention tmux 3.8 default changes
Date: Mon, 12 Oct 2026 00:38:25 +0000
Message-ID: <573028.patch.54a89e84158a@nixpkgs.nixlore.dev>
In-Reply-To: <573028@nixpkgs.nixlore.dev>
References: <573028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573028/commits/54a89e84158ad3339160168af7963f5acec13e91
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tmux 3.8 enables the mouse option by default, changes the default colours with new built-in themes, and removes display-panes -b.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/release-notes/rl-2611.section.md | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 599faa3f2147..1dc0a3c8b5ab 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -84,6 +84,9 @@
 - `lego` has been updated to 5.x, which has a changed CLI and state layout.
   See [upstream's v4 to v5 CLI migration guide](https://go-acme.github.io/lego/migration/cli/) for details.
 
+- `tmux` has been updated to 3.8, which changes some defaults: the `mouse` option is now on, and built-in light and dark themes replace the previous default colours (set the `theme` option to `terminal` to restore them).
+  `display-panes -b` has been removed. See the [changelog](https://github.com/tmux/tmux/raw/3.8/CHANGES) for details.
+
 - `xsecurelock` no longer supports authentication via htaccess files (`~/.xsecurelock.pw`) or via the `pamtester` program by default. Only the recommended PAM module is supported unless rebuilt with `withHtaccess` or `withPamtester`.
 
 - `keychain` has been updated to 3.x.x, which is a major and breaking rewrite of the program, including its CLI arguments. See [v3](https://github.com/danielrobbins/keychain/releases/tag/3.0.0) release notes for details and migration.
