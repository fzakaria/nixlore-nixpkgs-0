From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghgrab: init at 1.1.0
Date: Wed, 25 Mar 2026 20:29:51 +0000
Message-ID: <503495.c4129573043@nixpkgs.nixlore.dev>
In-Reply-To: <503495@nixpkgs.nixlore.dev>
References: <503495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503495#issuecomment-4129573043
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503495`
Commit: [`b1556eb65d8059fc50fa0fe977058190dae6108d`](https://github.com/NixOS/nixpkgs/commit/b1556eb65d8059fc50fa0fe977058190dae6108d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1556eb65d8059fc50fa0fe977058190dae6108d..pull/503495/head))
Merge: [`12cdfd0104d297d296b83c75576d74d0dc49d66e`](https://github.com/NixOS/nixpkgs/commit/12cdfd0104d297d296b83c75576d74d0dc49d66e)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/23562059088

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghgrab

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghgrab

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ghgrab

---

Error logs: `x86_64-darwin`

ghgrab
<pre>
failures:

---- agent_tree_invalid_url_returns_json_error stdout ----

thread &#x27;agent_tree_invalid_url_returns_json_error&#x27; (63670) panicked at tests/agent_cli_test.rs:10:5:
command failed:
thread &#x27;main&#x27; (63672) panicked at /nix/build/nix-10756-4230643429/ghgrab-1.1.0-vendor/source-registry-0/system-configuration-0.5.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    agent_tree_invalid_url_returns_json_error

test result: FAILED. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.53s

error: test failed, to rerun pass `--test agent_cli_test`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ghgrab

---

Error logs: `aarch64-darwin`

ghgrab
<pre>
failures:

---- agent_tree_invalid_url_returns_json_error stdout ----

thread &#x27;agent_tree_invalid_url_returns_json_error&#x27; (76434) panicked at tests/agent_cli_test.rs:10:5:
command failed:
thread &#x27;main&#x27; (76436) panicked at /nix/build/nix-14434-209948116/ghgrab-1.1.0-vendor/source-registry-0/system-configuration-0.5.1/src/dynamic_store.rs:154:1:
Attempted to create a NULL object.
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    agent_tree_invalid_url_returns_json_error

test result: FAILED. 1 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `--test agent_cli_test`</pre>
