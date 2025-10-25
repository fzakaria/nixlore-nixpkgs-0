From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.2.2 -> 0.3.0
Date: Sat, 25 Oct 2025 00:24:40 +0000
Message-ID: <455390.c3445318586@nixpkgs.nixlore.dev>
In-Reply-To: <455390@nixpkgs.nixlore.dev>
References: <455390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455390#issuecomment-3445318586
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 455390`
Commit: `1af8f7cdda42a8e82f9cca8e8197d7e563edc5dc`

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
### `x86_64-darwin`

  :x: 1 package failed to build:

- gleam

  :white_check_mark: 7 packages built:

- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
- models-dev
- opencode
- rcodesign
- uutils-coreutils
- uutils-coreutils-noprefix

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- vimacs

  :white_check_mark: 9 packages built:

- bun
- gleam
- helix-gpt
- home-assistant-custom-lovelace-modules.navbar-card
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

test result: FAILED. 1 passed; 15 failed; 0 ignored; 0 measured; 1 filtered out; finished in 7.62s

error: test failed, to rerun pass `-p test-output --lib`</pre>
