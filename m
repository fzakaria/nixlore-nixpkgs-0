From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.2.22 -> 1.2.23
Date: Mon, 29 Sep 2025 15:40:37 +0000
Message-ID: <447194.c3347718874@nixpkgs.nixlore.dev>
In-Reply-To: <447194@nixpkgs.nixlore.dev>
References: <447194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447194#issuecomment-3347718874
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447194`
Commit: [`675e165cd19c48b3542df88ea8c42b68ce9f0d79`](https://github.com/NixOS/nixpkgs/commit/675e165cd19c48b3542df88ea8c42b68ce9f0d79) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/675e165cd19c48b3542df88ea8c42b68ce9f0d79..pull/447194/head))
Merge: [`bd7c3fac651662f0a25a8dacaea14a5719598e46`](https://github.com/NixOS/nixpkgs/commit/bd7c3fac651662f0a25a8dacaea14a5719598e46)

Logs: https://github.com/delafthi/nixpkgs-review-gha/actions/runs/18100582849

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

test result: FAILED. 1 passed; 15 failed; 0 ignored; 0 measured; 1 filtered out; finished in 19.47s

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
