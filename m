From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motrix-next: init at 3.6.1
Date: Sat, 04 Apr 2026 10:30:41 +0000
Message-ID: <503233.c4186906570@nixpkgs.nixlore.dev>
In-Reply-To: <503233@nixpkgs.nixlore.dev>
References: <503233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503233#issuecomment-4186906570
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503233`
Commit: [`0c294a76ebfc2d31acafe81e3cc111cb4893978c`](https://github.com/NixOS/nixpkgs/commit/0c294a76ebfc2d31acafe81e3cc111cb4893978c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c294a76ebfc2d31acafe81e3cc111cb4893978c..pull/503233/head))
Merge: [`0df373f84f82de4578e13972b5ec5b55f9df030e`](https://github.com/NixOS/nixpkgs/commit/0df373f84f82de4578e13972b5ec5b55f9df030e)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/23976601653

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- motrix-next

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- motrix-next

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- motrix-next

---

Error logs: `x86_64-darwin`

motrix-next
<pre>test upnp::tests::get_status_empty_state_reports_inactive ... ok
test upnp::tests::new_state_has_no_mapped_ports ... ok
test upnp::tests::get_status_with_ports_reports_active ... ok
test tray::tests::tray_icon_image_does_not_panic ... ok

failures:

---- commands::protocol::tests::macos_tests::get_default_handler_bundle_id_returns_some_for_https stdout ----

thread &#x27;commands::protocol::tests::macos_tests::get_default_handler_bundle_id_returns_some_for_https&#x27; (240476) panicked at src/commands/protocol.rs:185:13:
expected a handler for https://
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    commands::protocol::tests::macos_tests::get_default_handler_bundle_id_returns_some_for_https

test result: FAILED. 185 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.10s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- motrix-next

---

Error logs: `aarch64-darwin`

motrix-next
<pre>test upnp::tests::get_status_empty_state_reports_inactive ... ok
test upnp::tests::get_status_with_ports_reports_active ... ok
test upnp::tests::new_state_has_no_mapped_ports ... ok
test tray::tests::tray_icon_image_does_not_panic ... ok

failures:

---- commands::protocol::tests::macos_tests::get_default_handler_bundle_id_returns_some_for_https stdout ----

thread &#x27;commands::protocol::tests::macos_tests::get_default_handler_bundle_id_returns_some_for_https&#x27; (110844) panicked at src/commands/protocol.rs:185:13:
expected a handler for https://
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    commands::protocol::tests::macos_tests::get_default_handler_bundle_id_returns_some_for_https

test result: FAILED. 185 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.05s

error: test failed, to rerun pass `--lib`</pre>
