From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang_28: 28.0.4 -> 28.1
Date: Wed, 17 Sep 2025 15:00:59 +0000
Message-ID: <443758.c3303424602@nixpkgs.nixlore.dev>
In-Reply-To: <443758@nixpkgs.nixlore.dev>
References: <443758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443758#issuecomment-3303424602
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443758`
Commit: `69df0c29b0cf4cf13cc3c2edaa71bdf21de136c3`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- beam28Packages.erlang-ls
- beamMinimal28Packages.erlang-ls

  :white_check_mark: 30 packages built:

- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- beam28Packages.elixir_1_19
- beam28Packages.elvis-erlang
- erlang_28 (beam28Packages.erlang)
- beam28Packages.erlfmt
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.livebook
- beam28Packages.pc
- beam28Packages.rebar
- beam28Packages.rebar3
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam28Packages.webdriver
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal28Packages.webdriver

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- beam28Packages.erlang-ls
- beamMinimal28Packages.erlang-ls

  :white_check_mark: 30 packages built:

- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- beam28Packages.elixir_1_19
- beam28Packages.elvis-erlang
- erlang_28 (beam28Packages.erlang)
- beam28Packages.erlfmt
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.livebook
- beam28Packages.pc
- beam28Packages.rebar
- beam28Packages.rebar3
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam28Packages.webdriver
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal28Packages.webdriver

---
### `aarch64-darwin`

  :white_check_mark: 32 packages built:

- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- beam28Packages.elixir_1_19
- beam28Packages.elvis-erlang
- erlang_28 (beam28Packages.erlang)
- beam28Packages.erlang-ls
- beam28Packages.erlfmt
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.livebook
- beam28Packages.pc
- beam28Packages.rebar
- beam28Packages.rebar3
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam28Packages.webdriver
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlang
- beamMinimal28Packages.erlang-ls
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal28Packages.webdriver

---

Error logs: `x86_64-linux`

beam28Packages.erlang-ls
<pre>  {test_server,ts_tc,3,[{file,&quot;test_server.erl&quot;},{line,1796}]},
  {test_server,run_test_case_eval1,6,[{file,&quot;test_server.erl&quot;},{line,1305}]}]}
..............................
%%% els_parser_macros_SUITE: .............
%%% els_progress_SUITE: ...
%%% els_rebar3_release_SUITE: .
%%% els_references_SUITE: .........................
%%% els_rename_SUITE: ..............
%%% els_server_SUITE: .
%%% els_signature_help_SUITE: .....
%%% els_text_SUITE: ...
%%% els_text_edit_SUITE: .
%%% els_workspace_symbol_SUITE: ...
%%% erlang_ls_SUITE: ..
EXPERIMENTAL: Writing retry specification at /build/source/_build/test/logs/retry.spec
              call rebar3 ct with &#x27;--retry&#x27; to re-run failing cases.
Failed 5 tests. Passed 344 tests.
Results written to &quot;/build/source/_build/test/logs/index.html&quot;.
===&gt; Failures occurred running tests: 5
</pre>

---

Error logs: `aarch64-linux`

beam28Packages.erlang-ls
<pre>  {test_server,ts_tc,3,[{file,&quot;test_server.erl&quot;},{line,1796}]},
  {test_server,run_test_case_eval1,6,[{file,&quot;test_server.erl&quot;},{line,1305}]}]}
..............................
%%% els_parser_macros_SUITE: .............
%%% els_progress_SUITE: ...
%%% els_rebar3_release_SUITE: .
%%% els_references_SUITE: .........................
%%% els_rename_SUITE: ..............
%%% els_server_SUITE: .
%%% els_signature_help_SUITE: .....
%%% els_text_SUITE: ...
%%% els_text_edit_SUITE: .
%%% els_workspace_symbol_SUITE: ...
%%% erlang_ls_SUITE: ..
EXPERIMENTAL: Writing retry specification at /build/source/_build/test/logs/retry.spec
              call rebar3 ct with &#x27;--retry&#x27; to re-run failing cases.
Failed 5 tests. Passed 344 tests.
Results written to &quot;/build/source/_build/test/logs/index.html&quot;.
===&gt; Failures occurred running tests: 5
</pre>
