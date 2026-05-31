From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netwatch: init at 0.25.4
Date: Sun, 31 May 2026 10:30:51 +0000
Message-ID: <526280.c4586422498@nixpkgs.nixlore.dev>
In-Reply-To: <526280@nixpkgs.nixlore.dev>
References: <526280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526280#issuecomment-4586422498
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526280`
Commit: [`ef24a96a56196a609584b675d371f897e6b43c24`](https://github.com/NixOS/nixpkgs/commit/ef24a96a56196a609584b675d371f897e6b43c24) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ef24a96a56196a609584b675d371f897e6b43c24..pull/526280/head))
Merge: [`327c3487b3f5ed8df1e3ea69ef9d810672fa3847`](https://github.com/NixOS/nixpkgs/commit/327c3487b3f5ed8df1e3ea69ef9d810672fa3847)

Logs: https://github.com/tomasriveral/nixpkgs-review-gha/actions/runs/26709955265

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netwatch

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- netwatch

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- netwatch

---

netwatch
<pre>
---- collectors::health::tests::tcp_probe_port_treats_connection_refused_as_success stdout ----

thread &#x27;collectors::health::tests::tcp_probe_port_treats_connection_refused_as_success&#x27; (49530) panicked at src/collectors/health.rs:731:57:
bind ephemeral port: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

---- collectors::health::tests::tcp_probe_port_succeeds_against_local_listener stdout ----

thread &#x27;collectors::health::tests::tcp_probe_port_succeeds_against_local_listener&#x27; (49528) panicked at src/collectors/health.rs:694:57:
bind ephemeral port: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    collectors::health::tests::tcp_probe_port_succeeds_against_local_listener
    collectors::health::tests::tcp_probe_port_treats_connection_refused_as_success

test result: FAILED. 463 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.30s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- netwatch

---

netwatch
<pre>
---- collectors::health::tests::tcp_probe_port_succeeds_against_local_listener stdout ----

thread &#x27;collectors::health::tests::tcp_probe_port_succeeds_against_local_listener&#x27; (88048) panicked at src/collectors/health.rs:694:57:
bind ephemeral port: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- collectors::health::tests::tcp_probe_port_treats_connection_refused_as_success stdout ----

thread &#x27;collectors::health::tests::tcp_probe_port_treats_connection_refused_as_success&#x27; (88050) panicked at src/collectors/health.rs:731:57:
bind ephemeral port: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    collectors::health::tests::tcp_probe_port_succeeds_against_local_listener
    collectors::health::tests::tcp_probe_port_treats_connection_refused_as_success

test result: FAILED. 463 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.30s

error: test failed, to rerun pass `--lib`</pre>
