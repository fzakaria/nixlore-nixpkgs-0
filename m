From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciinema-agg: 1.7.0 -> 1.8.1
Date: Mon, 18 May 2026 06:02:02 +0000
Message-ID: <517689.c4474820990@nixpkgs.nixlore.dev>
In-Reply-To: <517689@nixpkgs.nixlore.dev>
References: <517689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517689#issuecomment-4474820990
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517689`
Commit: [`4e01e31281e79f06096cab5ed70efe8c94f8df00`](https://github.com/NixOS/nixpkgs/commit/4e01e31281e79f06096cab5ed70efe8c94f8df00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e01e31281e79f06096cab5ed70efe8c94f8df00..pull/517689/head))
Merge: [`44f46d5f16cf2c3cc7df40c392c6ac9105ddfc78`](https://github.com/NixOS/nixpkgs/commit/44f46d5f16cf2c3cc7df40c392c6ac9105ddfc78)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/26015895986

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
thread &#x27;fonts::tests::platform_fonts_load_apple_color_emoji&#x27; (148695) panicked at src/fonts.rs:358:9:
assertion `left == right` failed
  left: None
 right: Some(&quot;Apple Color Emoji&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- renderer::tests::swash_renders_apple_color_emoji stdout ----

thread &#x27;renderer::tests::swash_renders_apple_color_emoji&#x27; (148713) panicked at src/renderer.rs:609:14:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    fonts::tests::platform_fonts_load_apple_color_emoji
    renderer::tests::swash_renders_apple_color_emoji

test result: FAILED. 56 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.14s

error: test failed, to rerun pass `--lib`</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- asciinema-agg

---

Error logs: `aarch64-darwin`

asciinema-agg
<pre>
thread &#x27;fonts::tests::platform_fonts_load_apple_color_emoji&#x27; (69950) panicked at src/fonts.rs:358:9:
assertion `left == right` failed
  left: None
 right: Some(&quot;Apple Color Emoji&quot;)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- renderer::tests::swash_renders_apple_color_emoji stdout ----

thread &#x27;renderer::tests::swash_renders_apple_color_emoji&#x27; (69967) panicked at src/renderer.rs:609:14:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: &quot;Operation not permitted&quot; }

failures:
    fonts::tests::platform_fonts_load_apple_color_emoji
    renderer::tests::swash_renders_apple_color_emoji

test result: FAILED. 56 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.09s

error: test failed, to rerun pass `--lib`</pre>
