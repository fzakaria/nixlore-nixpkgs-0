From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motrix-next: 3.6.8 -> 3.6.10
Date: Tue, 14 Apr 2026 12:42:52 +0000
Message-ID: <509936.c4243954536@nixpkgs.nixlore.dev>
In-Reply-To: <509936@nixpkgs.nixlore.dev>
References: <509936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509936#issuecomment-4243954536
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509936`
Commit: [`7c1d77bf13a3a5f17c69344d4a56aef3bd93d30a`](https://github.com/NixOS/nixpkgs/commit/7c1d77bf13a3a5f17c69344d4a56aef3bd93d30a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c1d77bf13a3a5f17c69344d4a56aef3bd93d30a..pull/509936/head))
Merge: [`b0a088849eec39ec2bb9c9322151b58f1de0198b`](https://github.com/NixOS/nixpkgs/commit/b0a088849eec39ec2bb9c9322151b58f1de0198b)

Logs: https://github.com/ccicnce113424/nixpkgs-review-gha/actions/runs/24398500346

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
<pre>test upnp::tests::new_state_has_no_mapped_ports ... ok
test db_guard::tests::all_versions_recognised ... ok
test db_guard::tests::unknown_version_detected ... ok
test db_guard::tests::multiple_unknown_versions ... ok

failures:

---- commands::proxy::tests::get_system_proxy_does_not_panic stdout ----

thread &#x27;commands::proxy::tests::get_system_proxy_does_not_panic&#x27; (331076) panicked at src/commands/proxy.rs:472:9:
assertion failed: result.is_ok()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    commands::proxy::tests::get_system_proxy_does_not_panic

test result: FAILED. 233 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.07s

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

---- commands::proxy::tests::get_system_proxy_does_not_panic stdout ----

thread &#x27;commands::proxy::tests::get_system_proxy_does_not_panic&#x27; (112294) panicked at src/commands/proxy.rs:472:9:
assertion failed: result.is_ok()
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    commands::proxy::tests::get_system_proxy_does_not_panic

test result: FAILED. 233 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.09s

error: test failed, to rerun pass `--lib`</pre>
