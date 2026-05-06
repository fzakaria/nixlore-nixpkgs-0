From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciinema-agg: 1.7.0 -> 1.8.1
Date: Wed, 06 May 2026 19:57:18 +0000
Message-ID: <517398.c4391586257@nixpkgs.nixlore.dev>
In-Reply-To: <517398@nixpkgs.nixlore.dev>
References: <517398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517398#issuecomment-4391586257
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517398`
Commit: [`f3b697338967748dc6632d57408518bf308f61b2`](https://github.com/NixOS/nixpkgs/commit/f3b697338967748dc6632d57408518bf308f61b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3b697338967748dc6632d57408518bf308f61b2..pull/517398/head))
Merge: [`8e96ee48c57e9b9e24e3cfaa3324651f87ebd5ae`](https://github.com/NixOS/nixpkgs/commit/8e96ee48c57e9b9e24e3cfaa3324651f87ebd5ae)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/25455318096

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- asciinema-agg

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- asciinema-agg

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- asciinema-agg

---

Error logs: `x86_64-darwin`

asciinema-agg
<pre>
thread &#x27;fonts::tests::platform_fonts_load_apple_color_emoji&#x27; (110008) panicked at src/fonts.rs:358:9:
assertion `left == right` failed
  left: None
 right: Some(&quot;Apple Color Emoji&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- renderer::tests::swash_renders_apple_color_emoji stdout ----

thread &#x27;renderer::tests::swash_renders_apple_color_emoji&#x27; (110024) panicked at src/renderer.rs:609:14:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    fonts::tests::platform_fonts_load_apple_color_emoji
    renderer::tests::swash_renders_apple_color_emoji

test result: FAILED. 56 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.19s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- asciinema-agg

---

Error logs: `aarch64-darwin`

asciinema-agg
<pre>
thread &#x27;fonts::tests::platform_fonts_load_apple_color_emoji&#x27; (100006) panicked at src/fonts.rs:358:9:
assertion `left == right` failed
  left: None
 right: Some(&quot;Apple Color Emoji&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- renderer::tests::swash_renders_apple_color_emoji stdout ----

thread &#x27;renderer::tests::swash_renders_apple_color_emoji&#x27; (100022) panicked at src/renderer.rs:609:14:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    fonts::tests::platform_fonts_load_apple_color_emoji
    renderer::tests::swash_renders_apple_color_emoji

test result: FAILED. 56 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.11s

error: test failed, to rerun pass `--lib`</pre>
