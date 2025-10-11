From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.2.23 -> 1.3.0
Date: Sat, 11 Oct 2025 19:02:04 +0000
Message-ID: <451076.c3393592691@nixpkgs.nixlore.dev>
In-Reply-To: <451076@nixpkgs.nixlore.dev>
References: <451076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451076#issuecomment-3393592691
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451076`
Commit: [`0dd5fa6ced65c6996317a85388af8445d87df85d`](https://github.com/NixOS/nixpkgs/commit/0dd5fa6ced65c6996317a85388af8445d87df85d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0dd5fa6ced65c6996317a85388af8445d87df85d..pull/451076/head))
Merge: [`be8beb717b4dfd5c054572cbfcdce6a22d6b1e69`](https://github.com/NixOS/nixpkgs/commit/be8beb717b4dfd5c054572cbfcdce6a22d6b1e69)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/18432815486

---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- bun
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- windmill

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- bun
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- windmill

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gleam

  :white_check_mark: 4 packages built:

- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode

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

test result: FAILED. 1 passed; 15 failed; 0 ignored; 0 measured; 1 filtered out; finished in 22.42s

error: test failed, to rerun pass `-p test-output --lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- bun
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
