From: "Shochraos" <Shochraos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zed-editor
Date: Sun, 11 Jan 2026 20:05:08 +0000
Message-ID: <479036.c3735642380@nixpkgs.nixlore.dev>
In-Reply-To: <479036@nixpkgs.nixlore.dev>
References: <479036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479036#issuecomment-3735642380
X-GitHub-Login: Shochraos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
test result: FAILED. 9 passed; 18 failed; 0 ignored; 0 measured; 4 filtered out; finished in 1.14s

error: test failed, to rerun pass `--lib`
error: Cannot build '/nix/store/0k8kgis15b2qgm21jqs7fm0x3b6c8d88-zed-editor-0.218.6.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/bdzdmj2yvza9k8bkfssjj0z80hh7a8l8-zed-editor-0.218.6-remote_server
         /nix/store/fv5mrg6l060v2npj5v16wc71zl4gyanh-zed-editor-0.218.6
       Last 25 log lines:
       >
       >
       > failures:
       >     zed::open_listener::tests::test_open_workspace_with_directory
       >     zed::open_listener::tests::test_open_workspace_with_nonexistent_files
       >     zed::open_listener::tests::test_reuse_flag_functionality
       >     zed::tests::test_bundled_files_editor
       >     zed::tests::test_disable_ai_crash
       >     zed::tests::test_navigation
       >     zed::tests::test_new_empty_workspace
       >     zed::tests::test_open_add_new
       >     zed::tests::test_open_and_save_new_file
       >     zed::tests::test_open_entry
       >     zed::tests::test_open_paths
       >     zed::tests::test_opening_excluded_paths
       >     zed::tests::test_pane_actions
       >     zed::tests::test_prefer_focused_window
       >     zed::tests::test_reopening_closed_items
       >     zed::tests::test_save_conflicting_item
       >     zed::tests::test_setting_language_when_saving_as_single_file_worktree
       >     zed::tests::test_window_edit_state_restoring_disabled
       >
       > test result: FAILED. 9 passed; 18 failed; 0 ignored; 0 measured; 4 filtered out; finished in 1.14s
       >
       > error: test failed, to rerun pass `--lib`
       For full logs, run:
         nix log /nix/store/0k8kgis15b2qgm21jqs7fm0x3b6c8d88-zed-editor-0.218.6.drv
```
Even with newest nix flake update on nixos-unstable it still fails the build.
Is that expected? 
I got enough RAM for the build
