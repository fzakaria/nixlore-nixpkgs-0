From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.41.0 -> 0.42.0
Date: Thu, 04 Jun 2026 19:24:50 +0000
Message-ID: <528052.c4625404871@nixpkgs.nixlore.dev>
In-Reply-To: <528052@nixpkgs.nixlore.dev>
References: <528052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528052#issuecomment-4625404871
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528052`
Commit: `bac94ee5925c889ce406cf085b33f51bb3e3dd6c`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- blazingjj
- lazyjj

  :white_check_mark: 5 packages built:

- ctags-lsp
- jj-fzf
- jj-vine
- jujutsu
- yatto

---

blazingjj
<pre>────────────┬───────────────────────────────────────────────────────────────────
    1     1 │ Some(
    2       │-    &quot;Modified regular file README:\n   1    1: AAABBB\n&quot;,
          2 │+    &quot;Modified regular file README:\n   1     : AAA\n        1: BBB\n&quot;,
    3     3 │ )
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`
Stopped on the first failure. Run `cargo insta test` to run all snapshots.

thread &#x27;commander::files::tests::get_file_diff&#x27; (2233) panicked at /build/blazingjj-0.8.0-vendor/source-registry-0/insta-1.47.2/src/runtime.rs:719:13:
snapshot assertion for &#x27;get_file_diff-3&#x27; failed in line 342
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    commander::files::tests::get_file_diff

test result: FAILED. 24 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.88s

error: test failed, to rerun pass `--bin blazingjj`</pre>

lazyjj
<pre>────────────┬───────────────────────────────────────────────────────────────────
    0     0 │ Some(
    1       │-    &quot;Modified regular file README:\n   1    1: AAABBB\n&quot;,
          1 │+    &quot;Modified regular file README:\n   1     : AAA\n        1: BBB\n&quot;,
    2     2 │ )
────────────┴───────────────────────────────────────────────────────────────────
To update snapshots run `cargo insta review`
Stopped on the first failure. Run `cargo insta test` to run all snapshots.

thread &#x27;commander::files::tests::get_file_diff&#x27; (2122) panicked at /build/lazyjj-0.6.1-vendor/source-registry-0/insta-1.43.1/src/runtime.rs:679:13:
snapshot assertion for &#x27;get_file_diff-3&#x27; failed in line 304
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    commander::files::tests::get_file_diff

test result: FAILED. 24 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 1.10s

error: test failed, to rerun pass `--bin lazyjj`</pre>
