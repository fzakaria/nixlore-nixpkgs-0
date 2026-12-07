From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: 1.27.0 -> 1.28.0
Date: Mon, 07 Dec 2026 22:28:28 +0000
Message-ID: <598329.c7498141081@nixpkgs.nixlore.dev>
In-Reply-To: <598329@nixpkgs.nixlore.dev>
References: <598329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598329#issuecomment-7498141081
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598329 --additional-package nixosTests.starship`
Commit: `8aaf6924a1c54fccd66e4c63b12ce619b69142f7`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- starship
- nixosTests.starship

---

starship
<pre>[TRACE] - (starship::config): Parsing color_string: red
[TRACE] - (starship::config): Read predefined color: red
[TRACE] - (starship::utils): Executing command &quot;bash&quot; with args [&quot;--norc&quot;, &quot;--noprofile&quot;, &quot;-i&quot;, &quot;-c&quot;, &quot;[ -n \&quot;$BASH_VERSION\&quot; ] &amp;&amp; printf &#x27;%s&#x27; \&quot;${1@P}\&quot;&quot;, &quot;bash&quot;, &quot;\\[\u{1b}]8;;https://x\u{1b}\\\\\\\\\\]a\\\\\\\\b\\\\$c\\\\`d\\[\u{1b}]8;;\u{1b}\\\\\\\\\\] \\[\u{1b}[31m\u{1b}]8;;https://x\u{1b}\\\\\\\\\\]v\\\\\\\\1\\\\$x\\[\u{1b}]8;;\u{7}\u{1b}[1m\\]%\\[\u{1b}[0m\u{1b}[0m\u{1b}]8;;\u{7}\\]\\\\\\\\a\\\\$b&quot;]
[TRACE] - (starship::utils): Creating Command for binary &quot;bash&quot;
[TRACE] - (starship::utils): Using &quot;/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash&quot; as &quot;bash&quot;
[TRACE] - (starship::utils): stdout: &quot;\\[\u{1b}]8;;https://x\u{1b}\\\\]a\\b$c`d\\[\u{1b}]8;;\u{1b}\\\\] \\[\u{1b}[31m\u{1b}]8;;https://x\u{1b}\\\\]v\\1$x\\[\u{1b}]8;;\u{7}\u{1b}[1m\\]%\\[\u{1b}[0m\u{1b}[0m\u{1b}]8;;\u{7}\\]\\a$b&quot;, stderr: &quot;bash: cannot set terminal process group (1): Inappropriate ioctl for device\nbash: no job control in this shell\n&quot;, exit code: &quot;Some(0)&quot;, took 7.650087ms

thread &#x27;utils::tests::bash_draws_a_prompt_as_the_terminal_is_given_it&#x27; (10282) panicked at src/utils/mod.rs:1161:9:
assertion `left == right` failed
  left: &quot;\u{1b}]8;;https://x\u{1b}\\a\\b$c`d\u{1b}]8;;\u{1b}\\ \u{1b}[31m\u{1b}]8;;https://x\u{1b}\\v\\1$x\u{1b}]8;;\u{7}\u{1b}[1m%\u{1b}[0m\u{1b}[0m\u{1b}]8;;\u{7}\\a$b&quot;
 right: &quot;\\[\u{1b}]8;;https://x\u{1b}\\\\]a\\b$c`d\\[\u{1b}]8;;\u{1b}\\\\] \\[\u{1b}[31m\u{1b}]8;;https://x\u{1b}\\\\]v\\1$x\\[\u{1b}]8;;\u{7}\u{1b}[1m\\]%\\[\u{1b}[0m\u{1b}[0m\u{1b}]8;;\u{7}\\]\\a$b&quot;
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    utils::tests::bash_draws_a_prompt_as_the_terminal_is_given_it

test result: FAILED. 1412 passed; 1 failed; 40 ignored; 0 measured; 0 filtered out; finished in 4.18s

error: test failed, to rerun pass `--lib`</pre>
