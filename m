From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nono: 0.57.0 -> 0.61.1
Date: Wed, 03 Jun 2026 08:38:34 +0000
Message-ID: <527191.c4610535478@nixpkgs.nixlore.dev>
In-Reply-To: <527191@nixpkgs.nixlore.dev>
References: <527191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527191#issuecomment-4610535478
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527191`
Commit: [`0c08048f8eb9d3b5b46db87aaf5c525db65192b2`](https://github.com/NixOS/nixpkgs/commit/0c08048f8eb9d3b5b46db87aaf5c525db65192b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c08048f8eb9d3b5b46db87aaf5c525db65192b2..pull/527191/head))
Merge: [`642d0c752cd0af6f368656143f225c2123c356a5`](https://github.com/NixOS/nixpkgs/commit/642d0c752cd0af6f368656143f225c2123c356a5)

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/26872177986

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nono

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nono

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nono

---

nono
<pre>note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- override_deny_alias_and_bypass_protection_merge_in_argv_order stdout ----

thread &#x27;override_deny_alias_and_bypass_protection_merge_in_argv_order&#x27; (166770) panicked at crates/nono-cli/tests/deprecated_schema.rs:296:5:
dry-run with mixed flags failed: stdout= stderr=warning: deprecated key &#x27;--override-deny&#x27; — use &#x27;--bypass-protection&#x27; instead (will be removed in v1.0.0, #594)

  nono v0.61.1
nono: Sandbox initialization failed: Refusing to grant &#x27;/nix&#x27; (source: group:system_read_macos) because it overlaps protected nono state root &#x27;/nix/build/nix-9922-3394231267/.home/.nono&#x27;.

failures:
    deprecated_override_deny_flag_emits_single_warning_on_stderr
    deprecated_override_deny_flag_warning_is_emitted_once_for_multiple_uses
    override_deny_alias_and_bypass_protection_merge_in_argv_order

test result: FAILED. 16 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.72s

error: test failed, to rerun pass `-p nono-cli --test deprecated_schema`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nono

---

nono
<pre>note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- override_deny_alias_and_bypass_protection_merge_in_argv_order stdout ----

thread &#x27;override_deny_alias_and_bypass_protection_merge_in_argv_order&#x27; (126285) panicked at crates/nono-cli/tests/deprecated_schema.rs:296:5:
dry-run with mixed flags failed: stdout= stderr=warning: deprecated key &#x27;--override-deny&#x27; — use &#x27;--bypass-protection&#x27; instead (will be removed in v1.0.0, #594)

  nono v0.61.1
nono: Sandbox initialization failed: Refusing to grant &#x27;/nix&#x27; (source: group:system_read_macos) because it overlaps protected nono state root &#x27;/nix/build/nix-6702-597332819/.home/.nono&#x27;.

failures:
    deprecated_override_deny_flag_emits_single_warning_on_stderr
    deprecated_override_deny_flag_warning_is_emitted_once_for_multiple_uses
    override_deny_alias_and_bypass_protection_merge_in_argv_order

test result: FAILED. 16 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.12s

error: test failed, to rerun pass `-p nono-cli --test deprecated_schema`</pre>
