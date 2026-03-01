From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovh-shai: init at 0.1.10
Date: Sun, 01 Mar 2026 03:18:12 +0000
Message-ID: <440709.c3978962246@nixpkgs.nixlore.dev>
In-Reply-To: <440709@nixpkgs.nixlore.dev>
References: <440709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440709#issuecomment-3978962246
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440709`
Commit: [`f36b7d5fe73c93f8490ba568d2fdf3ff5883ee70`](https://github.com/NixOS/nixpkgs/commit/f36b7d5fe73c93f8490ba568d2fdf3ff5883ee70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f36b7d5fe73c93f8490ba568d2fdf3ff5883ee70..pull/440709/head))
Merge: [`4e59c8bf20fc5e634934a9acb212a6dfbc369b80`](https://github.com/NixOS/nixpkgs/commit/4e59c8bf20fc5e634934a9acb212a6dfbc369b80)

Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/22534617759

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ovh-shai

---

Error logs: `x86_64-linux`

ovh-shai
<pre>test shell::pty::tests::test_session_id_format ... ok
test shell::pty::tests::test_unique_session_ids ... ok
test fc::tests::tests::test_session_exists ... ok
test fc::tests::tests::test_status_response ... ok

failures:

---- shell::pty::tests::test_multiple_pty_creation stdout ----

thread &#x27;shell::pty::tests::test_multiple_pty_creation&#x27; (9892) panicked at shai-cli/src/shell/pty.rs:439:45:
called `Result::unwrap()` on an `Err` value: &quot;Failed to open slave pty&quot;
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    shell::pty::tests::test_multiple_pty_creation

test result: FAILED. 25 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.10s

error: test failed, to rerun pass `-p shai --bin shai`</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ovh-shai

---

Error logs: `aarch64-linux`

ovh-shai
<pre>test fc::tests::tests::test_get_last_commands ... ok
test shell::pty::tests::test_unique_session_ids ... FAILED
test fc::tests::tests::test_session_exists ... ok
test fc::tests::tests::test_status_response ... ok

failures:

---- shell::pty::tests::test_unique_session_ids stdout ----

thread &#x27;shell::pty::tests::test_unique_session_ids&#x27; (9851) panicked at shai-cli/src/shell/pty.rs:382:42:
called `Result::unwrap()` on an `Err` value: &quot;Failed to open slave pty&quot;
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    shell::pty::tests::test_unique_session_ids

test result: FAILED. 25 passed; 1 failed; 0 ignored; 0 measured; 1 filtered out; finished in 0.10s

error: test failed, to rerun pass `-p shai --bin shai`</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ovh-shai

---

Error logs: `x86_64-darwin`

ovh-shai
<pre>
---- tools::mcp::tests::tests::test_mcp_http_integration stdout ----

thread &#x27;tools::mcp::tests::tests::test_mcp_http_integration&#x27; (203811) panicked at /nix/build/nix-31329-24779127/ovh-shai-0.1.10-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- tools::mcp::tests::tests::test_mcp_sse_integration stdout ----

thread &#x27;tools::mcp::tests::tests::test_mcp_sse_integration&#x27; (203812) panicked at /nix/build/nix-31329-24779127/ovh-shai-0.1.10-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.

failures:
    tools::mcp::tests::tests::test_mcp_http_integration
    tools::mcp::tests::tests::test_mcp_sse_integration

test result: FAILED. 73 passed; 2 failed; 0 ignored; 0 measured; 28 filtered out; finished in 1.03s

error: test failed, to rerun pass `-p shai-core --lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ovh-shai

---

Error logs: `aarch64-darwin`

ovh-shai
<pre>
---- tools::mcp::tests::tests::test_mcp_http_integration stdout ----

thread &#x27;tools::mcp::tests::tests::test_mcp_http_integration&#x27; (67197) panicked at /nix/build/nix-3755-3827485193/ovh-shai-0.1.10-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- tools::mcp::tests::tests::test_mcp_sse_integration stdout ----

thread &#x27;tools::mcp::tests::tests::test_mcp_sse_integration&#x27; (67198) panicked at /nix/build/nix-3755-3827485193/ovh-shai-0.1.10-vendor/system-configuration-0.6.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.

failures:
    tools::mcp::tests::tests::test_mcp_http_integration
    tools::mcp::tests::tests::test_mcp_sse_integration

test result: FAILED. 73 passed; 2 failed; 0 ignored; 0 measured; 28 filtered out; finished in 1.03s

error: test failed, to rerun pass `-p shai-core --lib`</pre>
