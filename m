From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdecl: 18.5 -> 18.7.2
Date: Sat, 30 May 2026 20:43:12 +0000
Message-ID: <526104.c4584612213@nixpkgs.nixlore.dev>
In-Reply-To: <526104@nixpkgs.nixlore.dev>
References: <526104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526104#issuecomment-4584612213
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526104`
Commit: [`edbec5e22d577febdf80c69b0f82be0914c0e15a`](https://github.com/NixOS/nixpkgs/commit/edbec5e22d577febdf80c69b0f82be0914c0e15a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/edbec5e22d577febdf80c69b0f82be0914c0e15a..pull/526104/head))
Merge: [`e72bc4f40a3d4aa39a9b8dfcb5bfe285a5e4da60`](https://github.com/NixOS/nixpkgs/commit/e72bc4f40a3d4aa39a9b8dfcb5bfe285a5e4da60)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26694212502

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526104-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/lgxkmcdj2300ayh0asp50i3dj1wqnp30-cdecl-18.7.2 \
  /nix/store/d1l4bsc1b5plcw1ip2a1vyhjlk5n258i-cdecl-18.7.2-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526104-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ixlvh4gkzhrggzlfh2bbn6myx6j2ywsw-cdecl-18.7.2 \
  /nix/store/xnw4mck7480q2g0396zlylvmpxlid5bk-cdecl-18.7.2-man
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cdecl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cdecl

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cdecl

---

cdecl
<pre>cc -DHAVE_CONFIG_H -I.  -I../lib -I../lib -I/include  -Wall -D_ISOC11_SOURCE -Wcast-align -Wcast-function-type -Wcomma -Wconditional-type-mismatch -Wconditional-uninitialized -Wconversion -Wduplicate-enum -Wembedded-directive -Wenum-enum-conversion -Wenum-float-conversion -Wextra -Wfloat-equal -Wfor-loop-analysis -Wformat-nonliteral -Wformat-signedness -Wformat-type-confusion -Wformat=2 -Widiomatic-parentheses -Wimplicit-fallthrough -Wlogical-op-parentheses -Wmisleading-indentation -Wnewline-eof -Wno-unknown-pragmas -Wredundant-decls -Wshadow -Wshift-sign-overflow -Wshorten-64-to-32 -Wsign-compare -Wsign-conversion -Wsometimes-uninitialized -Wstrict-prototypes -Wstring-conversion -Wtautological-compare -Wtautological-type-limit-compare -Wuninitialized -Wunreachable-code -Wunreachable-code-return -Wunused -Wwrite-strings     -g -O2 -c -o util.o util.c
cc -DHAVE_CONFIG_H -I.  -I../lib -I../lib -I/include  -Wall -D_ISOC11_SOURCE -Wcast-align -Wcast-function-type -Wcomma -Wconditional-type-mismatch -Wconditional-uninitialized -Wconversion -Wduplicate-enum -Wembedded-directive -Wenum-enum-conversion -Wenum-float-conversion -Wextra -Wfloat-equal -Wfor-loop-analysis -Wformat-nonliteral -Wformat-signedness -Wformat-type-confusion -Wformat=2 -Widiomatic-parentheses -Wimplicit-fallthrough -Wlogical-op-parentheses -Wmisleading-indentation -Wnewline-eof -Wno-unknown-pragmas -Wredundant-decls -Wshadow -Wshift-sign-overflow -Wshorten-64-to-32 -Wsign-compare -Wsign-conversion -Wsometimes-uninitialized -Wstrict-prototypes -Wstring-conversion -Wtautological-compare -Wtautological-type-limit-compare -Wuninitialized -Wunreachable-code -Wunreachable-code-return -Wunused -Wwrite-strings     -g -O2 -c -o autocomplete.o autocomplete.c
cc -Wall -D_ISOC11_SOURCE -Wcast-align -Wcast-function-type -Wcomma -Wconditional-type-mismatch -Wconditional-uninitialized -Wconversion -Wduplicate-enum -Wembedded-directive -Wenum-enum-conversion -Wenum-float-conversion -Wextra -Wfloat-equal -Wfor-loop-analysis -Wformat-nonliteral -Wformat-signedness -Wformat-type-confusion -Wformat=2 -Widiomatic-parentheses -Wimplicit-fallthrough -Wlogical-op-parentheses -Wmisleading-indentation -Wnewline-eof -Wno-unknown-pragmas -Wredundant-decls -Wshadow -Wshift-sign-overflow -Wshorten-64-to-32 -Wsign-compare -Wsign-conversion -Wsometimes-uninitialized -Wstrict-prototypes -Wstring-conversion -Wtautological-compare -Wtautological-type-limit-compare -Wuninitialized -Wunreachable-code -Wunreachable-code-return -Wunused -Wwrite-strings     -g -O2  -L/lib  -o cdecl parser.o lexer.o bit_util.o c_ast.o c_ast_check.o c_ast_util.o c_ast_warn.o c_keyword.o c_kind.o c_lang.o c_operator.o c_sglob.o c_sname.o c_type.o c_typedef.o cdecl.o cdecl_command.o cdecl_dym.o cdecl_keyword.o cdecl_term.o cli_options.o color.o config_file.o dam_lev.o did_you_mean.o dump.o english.o gibberish.o help.o literals.o options.o p_keyword.o p_kind.o p_macro.o p_predefine.o p_token.o parse.o print.o prompt.o read_line.o red_black.o set_options.o show.o slist.o strbuf.o util.o autocomplete.o ../lib/libgnu.a -lncurses
Undefined symbols for architecture x86_64:
  &quot;_unreachable&quot;, referenced from:
      _c_ast_visitor_error in c_ast_check.o
      _c_ast_visitor_warning in c_ast_warn.o
      _c_alignas_dump_impl in dump.o
      _c_ast_english in english.o
      _c_ast_visitor_english in english.o
      _c_ast_gibberish_impl in gibberish.o
      _c_ast_postfix_gibberish in gibberish.o
      ...
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:1962: cdecl] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-27536-1114766275/source/src&#x27;
make[1]: *** [Makefile:1863: all] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-27536-1114766275/source/src&#x27;
make: *** [Makefile:1606: all-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cdecl

---

cdecl
<pre>cc -DHAVE_CONFIG_H -I.  -I../lib -I../lib -I/include  -Wall -D_ISOC11_SOURCE -Wcast-align -Wcast-function-type -Wcomma -Wconditional-type-mismatch -Wconditional-uninitialized -Wconversion -Wduplicate-enum -Wembedded-directive -Wenum-enum-conversion -Wenum-float-conversion -Wextra -Wfloat-equal -Wfor-loop-analysis -Wformat-nonliteral -Wformat-signedness -Wformat-type-confusion -Wformat=2 -Widiomatic-parentheses -Wimplicit-fallthrough -Wlogical-op-parentheses -Wmisleading-indentation -Wnewline-eof -Wno-unknown-pragmas -Wredundant-decls -Wshadow -Wshift-sign-overflow -Wshorten-64-to-32 -Wsign-compare -Wsign-conversion -Wsometimes-uninitialized -Wstrict-prototypes -Wstring-conversion -Wtautological-compare -Wtautological-type-limit-compare -Wuninitialized -Wunreachable-code -Wunreachable-code-return -Wunused -Wwrite-strings     -g -O2 -c -o util.o util.c
cc -DHAVE_CONFIG_H -I.  -I../lib -I../lib -I/include  -Wall -D_ISOC11_SOURCE -Wcast-align -Wcast-function-type -Wcomma -Wconditional-type-mismatch -Wconditional-uninitialized -Wconversion -Wduplicate-enum -Wembedded-directive -Wenum-enum-conversion -Wenum-float-conversion -Wextra -Wfloat-equal -Wfor-loop-analysis -Wformat-nonliteral -Wformat-signedness -Wformat-type-confusion -Wformat=2 -Widiomatic-parentheses -Wimplicit-fallthrough -Wlogical-op-parentheses -Wmisleading-indentation -Wnewline-eof -Wno-unknown-pragmas -Wredundant-decls -Wshadow -Wshift-sign-overflow -Wshorten-64-to-32 -Wsign-compare -Wsign-conversion -Wsometimes-uninitialized -Wstrict-prototypes -Wstring-conversion -Wtautological-compare -Wtautological-type-limit-compare -Wuninitialized -Wunreachable-code -Wunreachable-code-return -Wunused -Wwrite-strings     -g -O2 -c -o autocomplete.o autocomplete.c
cc -Wall -D_ISOC11_SOURCE -Wcast-align -Wcast-function-type -Wcomma -Wconditional-type-mismatch -Wconditional-uninitialized -Wconversion -Wduplicate-enum -Wembedded-directive -Wenum-enum-conversion -Wenum-float-conversion -Wextra -Wfloat-equal -Wfor-loop-analysis -Wformat-nonliteral -Wformat-signedness -Wformat-type-confusion -Wformat=2 -Widiomatic-parentheses -Wimplicit-fallthrough -Wlogical-op-parentheses -Wmisleading-indentation -Wnewline-eof -Wno-unknown-pragmas -Wredundant-decls -Wshadow -Wshift-sign-overflow -Wshorten-64-to-32 -Wsign-compare -Wsign-conversion -Wsometimes-uninitialized -Wstrict-prototypes -Wstring-conversion -Wtautological-compare -Wtautological-type-limit-compare -Wuninitialized -Wunreachable-code -Wunreachable-code-return -Wunused -Wwrite-strings     -g -O2  -L/lib  -o cdecl parser.o lexer.o bit_util.o c_ast.o c_ast_check.o c_ast_util.o c_ast_warn.o c_keyword.o c_kind.o c_lang.o c_operator.o c_sglob.o c_sname.o c_type.o c_typedef.o cdecl.o cdecl_command.o cdecl_dym.o cdecl_keyword.o cdecl_term.o cli_options.o color.o config_file.o dam_lev.o did_you_mean.o dump.o english.o gibberish.o help.o literals.o options.o p_keyword.o p_kind.o p_macro.o p_predefine.o p_token.o parse.o print.o prompt.o read_line.o red_black.o set_options.o show.o slist.o strbuf.o util.o autocomplete.o ../lib/libgnu.a -lncurses
Undefined symbols for architecture arm64:
  &quot;_unreachable&quot;, referenced from:
      _c_ast_visitor_error in c_ast_check.o
      _c_ast_visitor_warning in c_ast_warn.o
      _c_alignas_dump_impl in dump.o
      _c_ast_english in english.o
      _c_ast_visitor_english in english.o
      _c_ast_gibberish_impl in gibberish.o
      _c_ast_postfix_gibberish in gibberish.o
      ...
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [Makefile:1962: cdecl] Error 1
make[2]: Leaving directory &#x27;/nix/build/nix-20575-3867719409/source/src&#x27;
make[1]: *** [Makefile:1863: all] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-20575-3867719409/source/src&#x27;
make: *** [Makefile:1606: all-recursive] Error 1</pre>
