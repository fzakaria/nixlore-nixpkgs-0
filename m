From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-generate: 0.22.1 -> 0.23.5
Date: Fri, 05 Sep 2025 10:56:09 +0000
Message-ID: <436502.c3257942651@nixpkgs.nixlore.dev>
In-Reply-To: <436502@nixpkgs.nixlore.dev>
References: <436502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436502#issuecomment-3257942651
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436502`
Commit: `64c6f95374a2d4bcc1237bf5e98d20680a0dee7f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- cargo-generate

---

Error logs: `x86_64-linux`

cargo-generate
<pre>test tests::auto_locate_template_prompts_when_multiple_cargo_generate_is_found ... ok
test user_parsed_input::tests::should_support_colon_abbreviations ... ok
test tests::auto_locate_template_returns_path_when_single_cargo_generate_is_found ... ok
test tests::auto_locate_template_recurses_to_resolve_subtemplates ... ok
test copy::tests::test_special_liquid_file_handling ... ok

failures:

---- hooks::system_mod::tests::test_system_module stdout ----

thread &#x27;hooks::system_mod::tests::test_system_module&#x27; panicked at src/hooks/system_mod.rs:201:14:
called `Result::unwrap()` on an `Err` value: ErrorRuntime(&quot;System command `/bin/cat file1` failed to execute: sh: line 1: /bin/cat: No such file or directory&quot;, none)

failures:
    hooks::system_mod::tests::test_system_module

test result: FAILED. 111 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

error: test failed, to rerun pass `--lib`</pre>
