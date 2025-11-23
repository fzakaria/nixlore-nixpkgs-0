From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jarl: init at 0.1.2
Date: Sun, 23 Nov 2025 21:48:07 +0000
Message-ID: <464385.c3568367584@nixpkgs.nixlore.dev>
In-Reply-To: <464385@nixpkgs.nixlore.dev>
References: <464385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464385#issuecomment-3568367584
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464385`
Commit: [`3e4dd0f6608f8b4e71cd4fadc7a044fb23d07c22`](https://github.com/NixOS/nixpkgs/commit/3e4dd0f6608f8b4e71cd4fadc7a044fb23d07c22) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3e4dd0f6608f8b4e71cd4fadc7a044fb23d07c22..pull/464385/head))
Merge: [`0ad2f92a97adbd0e69689c0f9e01e2b85f633b31`](https://github.com/NixOS/nixpkgs/commit/0ad2f92a97adbd0e69689c0f9e01e2b85f633b31)

Logs: https://github.com/Kupac/nixpkgs-review-gha/actions/runs/19617543122

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jarl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jarl

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- jarl

---

Error logs: `x86_64-darwin`

jarl
<pre>    9     9 │ 4 | unknown_field = [&quot;value&quot;]
   10    10 │   | ^^^^^^^^^^^^^
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`
Stopped on the first failure. Run `cargo insta test` to run all snapshots.

thread &#x27;toml::test_unknown_toml_field&#x27; (95257) panicked at /nix/build/nix-7232-3076608959/jarl-0.1.2-vendor/insta-1.43.1/src/runtime.rs:679:13:
snapshot assertion for &#x27;unknown_toml_field&#x27; failed in line 499

failures:
    assignment_op::test_assignment_wrong_value_from_toml
    toml::test_default_exclude_wrong_values
    toml::test_exclude_wrong_values
    toml::test_malformed_toml_syntax
    toml::test_unknown_toml_field

test result: FAILED. 91 passed; 5 failed; 0 ignored; 0 measured; 0 filtered out; finished in 3.50s

error: test failed, to rerun pass `-p jarl --test integration`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- jarl

---

Error logs: `aarch64-darwin`

jarl
<pre>    9     9 │ 4 | unknown_field = [&quot;value&quot;]
   10    10 │   | ^^^^^^^^^^^^^
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`
Stopped on the first failure. Run `cargo insta test` to run all snapshots.

thread &#x27;toml::test_unknown_toml_field&#x27; (103624) panicked at /nix/build/nix-14409-3010648051/jarl-0.1.2-vendor/insta-1.43.1/src/runtime.rs:679:13:
snapshot assertion for &#x27;unknown_toml_field&#x27; failed in line 499

failures:
    assignment_op::test_assignment_wrong_value_from_toml
    toml::test_default_exclude_wrong_values
    toml::test_exclude_wrong_values
    toml::test_malformed_toml_syntax
    toml::test_unknown_toml_field

test result: FAILED. 91 passed; 5 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.62s

error: test failed, to rerun pass `-p jarl --test integration`</pre>
