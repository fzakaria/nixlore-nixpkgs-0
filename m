From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.2.23 -> 1.3.0
Date: Sat, 11 Oct 2025 17:23:34 +0000
Message-ID: <450947.c3393524737@nixpkgs.nixlore.dev>
In-Reply-To: <450947@nixpkgs.nixlore.dev>
References: <450947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450947#issuecomment-3393524737
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 450947`
Commit: [`31fb21469e34b6b5c7be77b9a35bae43d0c598e9`](https://github.com/NixOS/nixpkgs/commit/31fb21469e34b6b5c7be77b9a35bae43d0c598e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31fb21469e34b6b5c7be77b9a35bae43d0c598e9..pull/450947/head))
Merge: [`c8ed0821eaac4423d100ebaa3213ada625ec521a`](https://github.com/NixOS/nixpkgs/commit/c8ed0821eaac4423d100ebaa3213ada625ec521a)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18431748219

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

test result: FAILED. 1 passed; 15 failed; 0 ignored; 0 measured; 1 filtered out; finished in 20.66s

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
