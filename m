From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.27.0 -> 1.28.1
Date: Thu, 12 Nov 2026 14:53:32 +0000
Message-ID: <587179.c6826986633@nixpkgs.nixlore.dev>
In-Reply-To: <587179@nixpkgs.nixlore.dev>
References: <587179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587179#issuecomment-6826986633
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587179`
Commit: `5ae70b23ecd757668274d8ead9a1cdea2d0a2dcc`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- zed-editor
- zed-editor-fhs

---

zed-editor
<pre>        PASS [   0.271s] zed::bin/zed zed::tests::test_open_paths_switches_to_best_workspace
        PASS [   0.240s] zed::bin/zed zed::tests::test_save_conflicting_item
        PASS [   0.361s] zed::bin/zed zed::tests::test_navigation
        PASS [   0.268s] zed::bin/zed zed::tests::test_reload_restores_project_windows_and_tabs
        PASS [   0.270s] zed::bin/zed zed::tests::test_quit_checks_all_workspaces_for_dirty_items
        PASS [   0.281s] zed::bin/zed zed::tests::test_reopening_closed_items
        PASS [   0.385s] zed::bin/zed zed::tests::test_open_and_save_new_file
        PASS [   0.295s] zed::bin/zed zed::tests::test_setting_language_when_saving_as_single_file_worktree
        PASS [   0.388s] zed::bin/zed zed::tests::test_open_paths_readme_selection
        PASS [   0.410s] zed::bin/zed zed::tests::test_open_remote_project_readme
        PASS [   1.117s] zed::bin/zed zed::tests::test_bundled_languages
------------
     Summary [   1.120s] 96 tests run: 96 passed, 2 skipped
Finished cargoNextestHook
checkPhase completed in 8 minutes 27 seconds
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install: cannot stat &#x27;target/x86_64-unknown-linux-gnu/release/remote_server&#x27;: No such file or directory</pre>
