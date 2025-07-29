From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.105.1 -> 0.106.1
Date: Tue, 29 Jul 2025 08:02:08 +0000
Message-ID: <427953.c3131164595@nixpkgs.nixlore.dev>
In-Reply-To: <427953@nixpkgs.nixlore.dev>
References: <427953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427953#issuecomment-3131164595
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427953`

Logs: https://github.com/MisileLab/nixpkgs-review-gha/actions/runs/16588352723

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- nushell
- nushellPlugins.formats
- nushellPlugins.gstat
- nushellPlugins.polars
- nushellPlugins.query
- tests.writers.simple.nu

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- nushell
- nushellPlugins.formats
- nushellPlugins.gstat
- nushellPlugins.polars
- nushellPlugins.query
- tests.writers.simple.nu

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- nushell
- tests.writers.simple.nu

  :white_check_mark: 4 packages built:

- nushellPlugins.formats
- nushellPlugins.gstat
- nushellPlugins.polars
- nushellPlugins.query

---

Error logs: `x86_64-darwin`

nushell
<pre>
---- plugins::stress_internals::test_local_socket stdout ----
=== stderr
stress_internals: args: ["/nix/build/nix-build-nushell-0.106.0.drv-23080-1474860490/source/target/debug/nu_plugin_stress_internals", "--stdio"]
stress_internals: args: ["/nix/build/nix-build-nushell-0.106.0.drv-23080-1474860490/source/target/debug/nu_plugin_stress_internals", "--stdio"]

thread 'plugins::stress_internals::test_local_socket' panicked at tests/plugins/stress_internals.rs:40:5:
assertion failed: result.err.contains("--local-socket")

failures:
    plugins::config::some
    plugins::stress_internals::test_exit_early_local_socket
    plugins::stress_internals::test_failing_local_socket_fallback
    plugins::stress_internals::test_local_socket

test result: FAILED. 1476 passed; 4 failed; 25 ignored; 0 measured; 4 filtered out; finished in 613.26s

error: test failed, to rerun pass `--test main`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- nushell
- tests.writers.simple.nu

  :white_check_mark: 4 packages built:

- nushellPlugins.formats
- nushellPlugins.gstat
- nushellPlugins.polars
- nushellPlugins.query

---

Error logs: `aarch64-darwin`

nushell
<pre>
---- plugins::stress_internals::test_local_socket stdout ----
=== stderr
stress_internals: args: ["/nix/build/nix-build-nushell-0.106.0.drv-12473-3853428850/source/target/debug/nu_plugin_stress_internals", "--stdio"]
stress_internals: args: ["/nix/build/nix-build-nushell-0.106.0.drv-12473-3853428850/source/target/debug/nu_plugin_stress_internals", "--stdio"]

thread 'plugins::stress_internals::test_local_socket' panicked at tests/plugins/stress_internals.rs:40:5:
assertion failed: result.err.contains("--local-socket")

failures:
    plugins::config::some
    plugins::stress_internals::test_exit_early_local_socket
    plugins::stress_internals::test_failing_local_socket_fallback
    plugins::stress_internals::test_local_socket

test result: FAILED. 1476 passed; 4 failed; 25 ignored; 0 measured; 4 filtered out; finished in 220.33s

error: test failed, to rerun pass `--test main`</pre>
