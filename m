From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam29Packages.erlang: 29.0-rc3 -> 29.0
Date: Wed, 13 May 2026 15:40:57 +0000
Message-ID: <519787.c4442720225@nixpkgs.nixlore.dev>
In-Reply-To: <519787@nixpkgs.nixlore.dev>
References: <519787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519787#issuecomment-4442720225
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 519787`
Commit: `24d2f5ca9c5086d5ee849332cb25718dd716a740`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.livebook
- beam29Packages.rebar3
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.livebook
- beamMinimal29Packages.rebar3

  :white_check_mark: 24 packages built:

- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam29Packages.elixir-ls
- beam29Packages.elixir_1_20
- beam29Packages.elvis-erlang
- beam29Packages.erlang
- beam29Packages.erlfmt
- beam29Packages.hex
- beam29Packages.pc
- beam29Packages.rebar
- beam29Packages.rebar3-nix
- beam29Packages.rebar3-proper
- beam29Packages.webdriver
- beamMinimal29Packages.elixir (beamMinimal29Packages.elixir_1_18)
- beamMinimal29Packages.elixir-ls
- beamMinimal29Packages.elixir_1_20
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.erlang
- beamMinimal29Packages.erlfmt
- beamMinimal29Packages.hex
- beamMinimal29Packages.pc
- beamMinimal29Packages.rebar
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- beamMinimal29Packages.webdriver

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.livebook
- beam29Packages.rebar3
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.livebook
- beamMinimal29Packages.rebar3

  :white_check_mark: 24 packages built:

- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam29Packages.elixir-ls
- beam29Packages.elixir_1_20
- beam29Packages.elvis-erlang
- beam29Packages.erlang
- beam29Packages.erlfmt
- beam29Packages.hex
- beam29Packages.pc
- beam29Packages.rebar
- beam29Packages.rebar3-nix
- beam29Packages.rebar3-proper
- beam29Packages.webdriver
- beamMinimal29Packages.elixir (beamMinimal29Packages.elixir_1_18)
- beamMinimal29Packages.elixir-ls
- beamMinimal29Packages.elixir_1_20
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.erlang
- beamMinimal29Packages.erlfmt
- beamMinimal29Packages.hex
- beamMinimal29Packages.pc
- beamMinimal29Packages.rebar
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- beamMinimal29Packages.webdriver

---

Error logs: `x86_64-linux`

beam29Packages.rebar3
<pre>

===&gt; Compiling eunit_formatters
===&gt; Compiling bbmustache
===&gt; Compiling ssl_verify_fun
===&gt; Compiling relx
===&gt; Compiling certifi
===&gt; Compiling rebar
===&gt; Compiling apps/rebar/test/rebar_ct_SUITE.erl failed
      \x{250C}\x{2500} apps/rebar/test/rebar_ct_SUITE.erl:
      \x{2502}
 1312 \x{2502}      false = lists:member(Opt, TestOpts).
      \x{2502}                           \x{2570}\x{2500}\x{2500} variable &#x27;Opt&#x27; exported from list (line 1306, column 19).
Exporting bindings from subexpressions other than block expressions is
deprecated and may yield an error in a future version of Erlang/OTP.
Please move the binding of &#x27;Opt&#x27; out of the list.
Compile directive &#x27;nowarn_export_var_subexpr&#x27; can be used to suppress
warnings in selected modules.

</pre>

---

Error logs: `aarch64-darwin`

beam29Packages.rebar3
<pre>

===&gt; Compiling eunit_formatters
===&gt; Compiling bbmustache
===&gt; Compiling ssl_verify_fun
===&gt; Compiling relx
===&gt; Compiling certifi
===&gt; Compiling rebar
===&gt; Compiling apps/rebar/test/rebar_ct_SUITE.erl failed
      \x{250C}\x{2500} apps/rebar/test/rebar_ct_SUITE.erl:
      \x{2502}
 1312 \x{2502}      false = lists:member(Opt, TestOpts).
      \x{2502}                           \x{2570}\x{2500}\x{2500} variable &#x27;Opt&#x27; exported from list (line 1306, column 19).
Exporting bindings from subexpressions other than block expressions is
deprecated and may yield an error in a future version of Erlang/OTP.
Please move the binding of &#x27;Opt&#x27; out of the list.
Compile directive &#x27;nowarn_export_var_subexpr&#x27; can be used to suppress
warnings in selected modules.

</pre>
