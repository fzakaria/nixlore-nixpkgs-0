From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxker: 0.11.1 -> 0.12.0
Date: Sat, 04 Oct 2025 11:43:05 +0000
Message-ID: <448404.c3368153513@nixpkgs.nixlore.dev>
In-Reply-To: <448404@nixpkgs.nixlore.dev>
References: <448404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448404#issuecomment-3368153513
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448404`
Commit: [`ff87bc4d9491e075ee3c45a7030ab9dc451955db`](https://github.com/NixOS/nixpkgs/commit/ff87bc4d9491e075ee3c45a7030ab9dc451955db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff87bc4d9491e075ee3c45a7030ab9dc451955db..pull/448404/head))
Merge: [`72b1a390fdfed1cd541a6d18257b29df4cb1f8be`](https://github.com/NixOS/nixpkgs/commit/72b1a390fdfed1cd541a6d18257b29df4cb1f8be)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/18243706653

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- oxker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- oxker

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- oxker

---

Error logs: `x86_64-darwin`

oxker
<pre>   23    23 │ &quot;      │ ( enter ) send docker container command                                            │      &quot;
   24    24 │ &quot;      │ ( d ) exec into a container                                                        │      &quot;
   25    25 │ &quot;      │ ( f ) force clear the screen &amp; redraw the gui                                      │      &quot;
   26    26 │ &quot;      │ ( 5 ) toggle this help information - or click heading                              │      &quot;
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`
Stopped on the first failure. Run `cargo insta test` to run all snapshots.

thread &#x27;ui::draw_blocks::help::tests::test_draw_blocks_help_custom_keymap_one_definition&#x27; panicked at /nix/build/nix-6630-2027877629/oxker-0.12.0-vendor/insta-1.43.2/src/runtime.rs:694:13:
snapshot assertion for &#x27;draw_blocks_help_custom_keymap_one_definition&#x27; failed in line 634

failures:
    ui::draw_blocks::help::tests::test_draw_blocks_help_custom_keymap_one_definition
    ui::draw_blocks::help::tests::test_draw_blocks_help_custom_keymap_two_definitions
    ui::draw_blocks::help::tests::test_draw_blocks_help_one_and_two_definitions

test result: FAILED. 191 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.25s

error: test failed, to rerun pass `--bin oxker`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- oxker

---

Error logs: `aarch64-darwin`

oxker
<pre>   24    24 │ &quot;        │ ( d ) exec into a container                                                                │        &quot;
   25    25 │ &quot;        │ ( f ) force clear the screen &amp; redraw the gui                                              │        &quot;
   26    26 │ &quot;        │ ( 5 ) toggle this help information - or click heading                                      │        &quot;
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`
Stopped on the first failure. Run `cargo insta test` to run all snapshots.

thread &#x27;ui::draw_blocks::help::tests::test_draw_blocks_help_one_and_two_definitions&#x27; panicked at /nix/build/nix-5055-2999592725/oxker-0.12.0-vendor/insta-1.43.2/src/runtime.rs:694:13:
snapshot assertion for &#x27;draw_blocks_help_one_and_two_definitions&#x27; failed in line 739
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    ui::draw_blocks::help::tests::test_draw_blocks_help_custom_keymap_one_definition
    ui::draw_blocks::help::tests::test_draw_blocks_help_custom_keymap_two_definitions
    ui::draw_blocks::help::tests::test_draw_blocks_help_one_and_two_definitions

test result: FAILED. 191 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.10s

error: test failed, to rerun pass `--bin oxker`</pre>
