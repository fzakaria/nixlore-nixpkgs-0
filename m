From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fh: 0.1.26 -> 0.1.27
Date: Sun, 28 Dec 2025 00:23:16 +0000
Message-ID: <474673.c3694322636@nixpkgs.nixlore.dev>
In-Reply-To: <474673@nixpkgs.nixlore.dev>
References: <474673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474673#issuecomment-3694322636
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474673`
Commit: [`9706187f4ccfdeabbb3d428c5b6bb6945d8c879a`](https://github.com/NixOS/nixpkgs/commit/9706187f4ccfdeabbb3d428c5b6bb6945d8c879a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9706187f4ccfdeabbb3d428c5b6bb6945d8c879a..pull/474673/head))
Merge: [`8cd26b084917a0c69c602103ff6de96087cb5441`](https://github.com/NixOS/nixpkgs/commit/8cd26b084917a0c69c602103ff6de96087cb5441)

Logs: https://github.com/iamanaws/nixpkgs-review-gha/actions/runs/20546156497

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fh

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- fh

---

Error logs: `x86_64-darwin`

fh
<pre>
---- cli::cmd::eject::test::versioned_flakehub_to_github stdout ----

thread &#x27;cli::cmd::eject::test::versioned_flakehub_to_github&#x27; (303065) panicked at /nix/build/nix-61119-3344827654/fh-0.1.27-vendor/once_cell-1.21.1/src/lib.rs:1311:25:
Lazy instance has previously been poisoned

failures:
    cli::cmd::convert::test::nixpkgs_release_to_flakehub
    cli::cmd::convert::test::nixpkgs_to_flakehub
    cli::cmd::convert::test::test_flake1_convert
    cli::cmd::convert::test::test_nixpkgs_from_registry
    cli::cmd::eject::test::flakehub_nixpkgs_to_github
    cli::cmd::eject::test::flakehub_to_github
    cli::cmd::eject::test::test_flake8_eject
    cli::cmd::eject::test::versioned_flakehub_to_github

test result: FAILED. 10 passed; 8 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.02s

error: test failed, to rerun pass `--bin fh`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- fh

---

Error logs: `aarch64-darwin`

fh
<pre>
---- cli::cmd::eject::test::versioned_flakehub_to_github stdout ----

thread &#x27;cli::cmd::eject::test::versioned_flakehub_to_github&#x27; (80749) panicked at /nix/build/nix-11194-1785084472/fh-0.1.27-vendor/once_cell-1.21.1/src/lib.rs:1311:25:
Lazy instance has previously been poisoned

failures:
    cli::cmd::convert::test::nixpkgs_release_to_flakehub
    cli::cmd::convert::test::nixpkgs_to_flakehub
    cli::cmd::convert::test::test_flake1_convert
    cli::cmd::convert::test::test_nixpkgs_from_registry
    cli::cmd::eject::test::flakehub_nixpkgs_to_github
    cli::cmd::eject::test::flakehub_to_github
    cli::cmd::eject::test::test_flake8_eject
    cli::cmd::eject::test::versioned_flakehub_to_github

test result: FAILED. 10 passed; 8 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--bin fh`</pre>
