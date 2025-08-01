From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.4.2 -> 2.4.3
Date: Fri, 01 Aug 2025 05:55:00 +0000
Message-ID: <429764.c3142466882@nixpkgs.nixlore.dev>
In-Reply-To: <429764@nixpkgs.nixlore.dev>
References: <429764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429764#issuecomment-3142466882
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429764`
Commit: `9048da1eb20bf54d6f4df8a78de65ad59eb3b7f3`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- gleam

  :white_check_mark: 7 packages built:

- deno
- era
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- silverbullet

---
### `aarch64-darwin`

  :white_check_mark: 8 packages built:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- silverbullet

---

Error logs: `x86_64-darwin`

gleam
<pre>thread 'tests::echo::echo_custom_type' panicked at /nix/var/nix/builds/nix-build-gleam-1.11.1.drv-1/b/gleam-1.11.1-vendor/insta-1.41.1/src/runtime.rs:680:13:
snapshot assertion for 'javascript-echo_custom_type' failed in line 140

failures:
    tests::echo::echo_bitarray
    tests::echo::echo_bool
    tests::echo::echo_custom_type
    tests::echo::echo_float
    tests::echo::echo_function
    tests::echo::echo_importing_module_named_inspect
    tests::echo::echo_int
    tests::echo::echo_list
    tests::echo::echo_nil
    tests::echo::echo_string
    tests::echo::echo_tuple

test result: FAILED. 1 passed; 11 failed; 0 ignored; 0 measured; 1 filtered out; finished in 10.09s

error: test failed, to rerun pass `-p test-output --lib`</pre>
