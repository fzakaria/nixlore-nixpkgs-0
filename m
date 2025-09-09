From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.2.0 -> 0.2.2
Date: Tue, 09 Sep 2025 22:01:31 +0000
Message-ID: <441583.c3272418482@nixpkgs.nixlore.dev>
In-Reply-To: <441583@nixpkgs.nixlore.dev>
References: <441583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441583#issuecomment-3272418482
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441583`
Commit: [`04da692121e320e5fe1a34394a4ddbcc14a9ca99`](https://github.com/NixOS/nixpkgs/commit/04da692121e320e5fe1a34394a4ddbcc14a9ca99) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04da692121e320e5fe1a34394a4ddbcc14a9ca99..pull/441583/head))
Merge: [`0bc71b8630225582348acd72430d40bd5d704021`](https://github.com/NixOS/nixpkgs/commit/0bc71b8630225582348acd72430d40bd5d704021)

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17595343193

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gleam

  :white_check_mark: 6 packages built:

- helix-gpt
- models-dev
- opencode
- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---

Error logs: `x86_64-darwin`

gleam
<pre>failures:
    tests::echo::echo_bitarray
    tests::echo::echo_bool
    tests::echo::echo_charlist
    tests::echo::echo_circular_reference
    tests::echo::echo_custom_type
    tests::echo::echo_float
    tests::echo::echo_function
    tests::echo::echo_importing_module_named_inspect
    tests::echo::echo_int
    tests::echo::echo_list
    tests::echo::echo_nil
    tests::echo::echo_singleton
    tests::echo::echo_string
    tests::echo::echo_tuple
    tests::echo::echo_with_message

test result: FAILED. 1 passed; 15 failed; 0 ignored; 0 measured; 1 filtered out; finished in 32.89s

error: test failed, to rerun pass `-p test-output --lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- bun
- gleam
- helix-gpt
- models-dev
- opencode
- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix
