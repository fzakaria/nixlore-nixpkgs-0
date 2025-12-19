From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] treewide: prepare Rust packages for structuredAttrs by fixing checkFlags
Date: Fri, 19 Dec 2025 18:46:37 +0000
Message-ID: <472429.c3676136987@nixpkgs.nixlore.dev>
In-Reply-To: <472429@nixpkgs.nixlore.dev>
References: <472429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472429#issuecomment-3676136987
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 472429`
Commit: `ae69c7ffaa82f6a42c9cd16c1a00c18576574bd2`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- martin

  :x: 1 package failed to build:

- roc

  :white_check_mark: 26 packages built:

- blightmud
- blightmud-tts
- cargo-bisect-rustc
- cargo-deadlinks
- cargo-geiger
- cargo-sweep
- cargo-valgrind
- ego
- flip-link
- gitlab-clippy
- grcov
- hullcaster
- karlender
- lighthouse
- mdbook-pandoc
- mdcat
- nixpkgs-manual
- nixseparatedebuginfod2
- phira
- phira-free
- phira-unwrapped
- prmt
- sheldon
- sourcepawn-studio
- tokio-console
- xwin

---

Error logs: `x86_64-linux`

roc
<pre>    test_snapshots::when_in_binop_in_assign_with_sneaky_newline
    test_snapshots::when_in_function
    test_snapshots::when_in_function_python_style_indent
    test_snapshots::where_and_implements_lookalikes
    test_snapshots::where_clause_function
    test_snapshots::where_clause_multiple_bound_abilities
    test_snapshots::where_clause_multiple_has
    test_snapshots::where_clause_multiple_has_across_newlines
    test_snapshots::where_clause_non_function
    test_snapshots::where_clause_on_newline
    test_snapshots::where_ident
    test_snapshots::where_implements_lots_of_newlines
    test_snapshots::where_in_parens
    test_snapshots::where_in_tuple_after_comment
    test_snapshots::where_in_tuple_plain
    test_snapshots::where_newline_p_implements

test result: FAILED. 376 passed; 270 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.03s

error: test failed, to rerun pass `-p test_syntax --test test_snapshots`</pre>

EDIT: roc is broken on hydra already https://hydra.nixos.org/job/nixpkgs/unstable/roc.x86_64-linux
