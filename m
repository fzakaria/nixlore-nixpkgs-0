From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "doc/rl-2611: add Emacs 31.1"
Date: Tue, 25 Aug 2026 02:41:19 +0000
Message-ID: <556292.patch.3532c0dda97f@nixpkgs.nixlore.dev>
In-Reply-To: <556292@nixpkgs.nixlore.dev>
References: <556292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556292/commits/3532c0dda97f36bc0e5178be56733fb6dff31907
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 47a4ab7a966902f2fde313cb7e77ce1b967a6173.

It was prematurely added, since the PR it belongs to only updates
emacs31 attrs, not top-level emacs attrs.

See https://github.com/NixOS/nixpkgs/pull/556042#discussion_r3847137386
for context.
---
 doc/release-notes/rl-2611.section.md | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 51c0a4e2ccb7..962a303c1a83 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -16,11 +16,6 @@
   +nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.zst";
   ```
 
-- Emacs has been updated to 31.1.
-  This introduces some backwards‐incompatible changes; see the NEWS for details.
-  NEWS can be viewed from Emacs by typing `C-h n`, or by clicking `Help->Emacs News` from the menu bar.
-  It can also be browsed [online](https://cgit.git.savannah.gnu.org/cgit/emacs.git/tree/etc/NEWS?h=emacs-31).
-
 - `sing-box` now supports NaïveProxy outbounds.
 
 ## Backward Incompatibilities {#sec-nixpkgs-release-26.11-incompatibilities}
