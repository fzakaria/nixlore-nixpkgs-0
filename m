From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: 0.7.3 -> 0.8.0
Date: Fri, 24 Apr 2026 14:17:56 +0000
Message-ID: <512536.c4313866765@nixpkgs.nixlore.dev>
In-Reply-To: <512536@nixpkgs.nixlore.dev>
References: <512536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512536#issuecomment-4313866765
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512536`
Commit: [`ca9d8b87d705c9444bd8507ad8136ee1aedd731f`](https://github.com/NixOS/nixpkgs/commit/ca9d8b87d705c9444bd8507ad8136ee1aedd731f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca9d8b87d705c9444bd8507ad8136ee1aedd731f..pull/512536/head))
Merge: [`670983586845ad14c903b5811b9d9be7ba8cb4c6`](https://github.com/NixOS/nixpkgs/commit/670983586845ad14c903b5811b9d9be7ba8cb4c6)

Logs: https://github.com/musjj/nixpkgs-review-gha/actions/runs/24893009206

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wrkflw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wrkflw

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wrkflw

---

Error logs: `x86_64-darwin`

wrkflw
<pre>test watcher::tests::run_returns_promptly_when_shutdown_triggers_during_drain ... ok
test watcher::tests::shutdown_unblocks_run_even_when_reporter_callback_is_wedged ... ok
test watcher::tests::end_to_end_pipeline_delivers_watch_event ... FAILED

failures:

---- watcher::tests::end_to_end_pipeline_delivers_watch_event stdout ----
[14:17:08] ● Watching /nix/build/nix-7235-3497068853/.tmp99NPnE for changes (event=push, debounce=50ms)
[14:17:13] ● Watch loop received shutdown signal; exiting.

thread &#x27;watcher::tests::end_to_end_pipeline_delivers_watch_event&#x27; (120830) panicked at crates/watcher/src/watcher.rs:723:9:
callback must receive at least one WatchEvent end-to-end

failures:
    watcher::tests::end_to_end_pipeline_delivers_watch_event

test result: FAILED. 45 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 6.99s

error: test failed, to rerun pass `-p wrkflw-watcher --lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wrkflw

---

Error logs: `aarch64-darwin`

wrkflw
<pre>test debouncer::tests::long_debounce_window_still_terminates_within_budget ... ok
test watcher::tests::shutdown_unblocks_run_even_when_reporter_callback_is_wedged ... ok
test watcher::tests::end_to_end_pipeline_delivers_watch_event ... FAILED

failures:

---- watcher::tests::end_to_end_pipeline_delivers_watch_event stdout ----
[14:06:03] ● Watching /nix/build/nix-4342-676897305/.tmphYXyYC for changes (event=push, debounce=50ms)
[14:06:08] ● Watch loop received shutdown signal; exiting.

thread &#x27;watcher::tests::end_to_end_pipeline_delivers_watch_event&#x27; (70053) panicked at crates/watcher/src/watcher.rs:723:9:
callback must receive at least one WatchEvent end-to-end

failures:
    watcher::tests::end_to_end_pipeline_delivers_watch_event

test result: FAILED. 45 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 5.79s

error: test failed, to rerun pass `-p wrkflw-watcher --lib`</pre>
