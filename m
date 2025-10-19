From: "jasonxue1" <jasonxue1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asterisk: drop v18, bump asterisk-lts and asterisk alias, add v23
Date: Sun, 19 Oct 2025 16:41:02 +0000
Message-ID: <453553.c3419794424@nixpkgs.nixlore.dev>
In-Reply-To: <453553@nixpkgs.nixlore.dev>
References: <453553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453553#issuecomment-3419794424
X-GitHub-Login: jasonxue1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453553`
Commit: [`349068aee2f0052077bc3e46399889e4cd14ab87`](https://github.com/NixOS/nixpkgs/commit/349068aee2f0052077bc3e46399889e4cd14ab87) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/349068aee2f0052077bc3e46399889e4cd14ab87..pull/453553/head))
Merge: [`85d6f0ccec59c60cc2f6e0396409802aff441edf`](https://github.com/NixOS/nixpkgs/commit/85d6f0ccec59c60cc2f6e0396409802aff441edf)

Logs: https://github.com/jasonxue1/nixpkgs-review-gha/actions/runs/18633079689

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- asterisk-module-sccp

  :white_check_mark: 2 packages built:

- asterisk-ldap
- asterisk_23

---

Error logs: `x86_64-linux`

asterisk-module-sccp
<pre>  CCLD     libast.la
make[3]: Leaving directory &#x27;/build/source/src/pbx_impl/ast&#x27;
Making all in pbx_impl/ast117/
make[3]: Entering directory &#x27;/build/source/src/pbx_impl/ast117&#x27;
  CC       libast117_la-ast117.lo
ast117.c: In function &#x27;sccp_astwrap_get_channel_macroexten&#x27;:
ast117.c:3044:24: error: implicit declaration of function &#x27;ast_channel_macroexten&#x27;; did you mean &#x27;pbx_channel_macroexten&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 3044 |                 return ast_channel_##_field(channel-&gt;owner);                                                    \
      |                        ^~~~~~~~~~~~
ast117.c:3066:5: note: in expansion of macro &#x27;DECLARE_PBX_CHANNEL_STRGET&#x27;
 3066 |     DECLARE_PBX_CHANNEL_STRGET(macroexten)
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated due to -Wfatal-errors.
make[3]: *** [Makefile:585: libast117_la-ast117.lo] Error 1
make[3]: Leaving directory &#x27;/build/source/src/pbx_impl/ast117&#x27;
make[2]: *** [Makefile:1109: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:668: all] Error 2
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:615: all-recursive] Error 1</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- asterisk-module-sccp

  :white_check_mark: 2 packages built:

- asterisk-ldap
- asterisk_23

---

Error logs: `aarch64-linux`

asterisk-module-sccp
<pre>  CCLD     libast.la
make[3]: Leaving directory &#x27;/build/source/src/pbx_impl/ast&#x27;
Making all in pbx_impl/ast117/
make[3]: Entering directory &#x27;/build/source/src/pbx_impl/ast117&#x27;
  CC       libast117_la-ast117.lo
ast117.c: In function &#x27;sccp_astwrap_get_channel_macroexten&#x27;:
ast117.c:3044:24: error: implicit declaration of function &#x27;ast_channel_macroexten&#x27;; did you mean &#x27;pbx_channel_macroexten&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
 3044 |                 return ast_channel_##_field(channel-&gt;owner);                                                    \
      |                        ^~~~~~~~~~~~
ast117.c:3066:5: note: in expansion of macro &#x27;DECLARE_PBX_CHANNEL_STRGET&#x27;
 3066 |     DECLARE_PBX_CHANNEL_STRGET(macroexten)
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated due to -Wfatal-errors.
make[3]: *** [Makefile:585: libast117_la-ast117.lo] Error 1
make[3]: Leaving directory &#x27;/build/source/src/pbx_impl/ast117&#x27;
make[2]: *** [Makefile:1109: all-recursive] Error 1
make[2]: Leaving directory &#x27;/build/source/src&#x27;
make[1]: *** [Makefile:668: all] Error 2
make[1]: Leaving directory &#x27;/build/source/src&#x27;
make: *** [Makefile:615: all-recursive] Error 1</pre>
