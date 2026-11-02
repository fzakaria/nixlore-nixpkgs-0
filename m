From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doc/release-notes: mention btrfs-assistant 3.0.0 breaking changes
Date: Mon, 02 Nov 2026 22:58:44 +0000
Message-ID: <582450.patch.8d3ab8d9c766@nixpkgs.nixlore.dev>
In-Reply-To: <582450@nixpkgs.nixlore.dev>
References: <582450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582450/commits/8d3ab8d9c766c59ae299b3b5113eee0bb35d60c8
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 0a393f639f3b..775cf5678883 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -29,6 +29,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `btrfs-assistant` is updated to 3.0.0. The GUI runs without root and talks to a root helper that the system bus starts on demand. Without the helper registered with D-Bus, systemd and polkit, the GUI fails with "The name is not activatable". On NixOS, set `programs.btrfs-assistant.enable = true;` to register the helper. `btrfs-assistant-bin` and `btrfs-assistant-launcher` are removed, and `btrfs-assistant` is now the program itself.
+
 - `pmd` has been updated from 6 to 7. Its command-line interface now uses subcommands: use `pmd check`, `pmd cpd`, `pmd cpd-gui`, `pmd designer`, and `pmd ast-dump` in place of the former standalone commands. The `bgastviewer` and `designerold` tools have been removed. See the [PMD 7 migration guide](https://docs.pmd-code.org/latest/pmd_userdocs_migrating_to_pmd7.html) for other breaking changes.
 
 - `roadrunner` has been updated from 2025.1.15 to 3.0.0, which contains several breaking changes:
