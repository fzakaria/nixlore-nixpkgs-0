From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-pandoc: init at 0.10.5
Date: Sat, 04 Oct 2025 20:23:53 +0000
Message-ID: <448587.c3368519167@nixpkgs.nixlore.dev>
In-Reply-To: <448587@nixpkgs.nixlore.dev>
References: <448587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448587#issuecomment-3368519167
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448587`
Commit: [`b77e65fa4153951e61037c3c69b792dac543d05a`](https://github.com/NixOS/nixpkgs/commit/b77e65fa4153951e61037c3c69b792dac543d05a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b77e65fa4153951e61037c3c69b792dac543d05a..pull/448587/head))
Merge: [`ea917f66b2e799eeec588881e922ceef1e80aa99`](https://github.com/NixOS/nixpkgs/commit/ea917f66b2e799eeec588881e922ceef1e80aa99)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18247867876

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mdbook-pandoc

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mdbook-pandoc

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mdbook-pandoc

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mdbook-pandoc

---

Error logs: `aarch64-darwin`

mdbook-pandoc
<pre>    4       │-Type  H &lt;return&gt;  for immediate help.
    5       │- ...
    6       │-
    7       │-l.74         \begin{itemize}
          0 │+pandoc: getCurrentDirectory:getWorkingDirectory: does not exist (Current working directory no longer exists)
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`
Stopped on the first failure. Run `cargo insta test` to run all snapshots.

thread &#x27;pandoc::tests::five_item_deep_list&#x27; panicked at /nix/build/nix-35250-4052718782/mdbook-pandoc-0.10.5-vendor/insta-1.43.1/src/runtime.rs:679:13:
snapshot assertion for &#x27;five_item_deep_list&#x27; failed in line 112
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    pandoc::tests::five_item_deep_list

test result: FAILED(B. 47 passed; 1 failed; 2 ignored; 0 measured; 18 filtered out; finished in 2.77s

error: test failed, to rerun pass `--lib`</pre>
