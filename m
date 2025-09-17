From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRebar3: fix OTP 28 compatibility
Date: Wed, 17 Sep 2025 04:16:48 +0000
Message-ID: <443648.c3301247185@nixpkgs.nixlore.dev>
In-Reply-To: <443648@nixpkgs.nixlore.dev>
References: <443648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443648#issuecomment-3301247185
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443648 --additional-package nixosTests.pleroma --additional-package nixosTests.ejabberd --additional-package nixosTests.akkoma`
Commit: `f75d34b36869e074804d7ff8bb36a02a4204aef3`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- beam28Packages.erlang-ls
- beamMinimal28Packages.erlang-ls

  :white_check_mark: 3 tests built:

- nixosTests.akkoma
- nixosTests.ejabberd
- nixosTests.pleroma

  :white_check_mark: 37 packages built:

- akkoma
- beam26Packages.elvis-erlang
- beam26Packages.erlang-ls
- beam26Packages.lfe (beam26Packages.lfe_2_1)
- beam26Packages.pc
- beam26Packages.rebar3-nix
- beam26Packages.rebar3-proper
- elvis-erlang (beam27Packages.elvis-erlang)
- erlang-ls (beam27Packages.erlang-ls)
- lfe (beam27Packages.lfe, lfe_2_1)
- beam27Packages.pc
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- beam28Packages.elvis-erlang
- beam28Packages.pc
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beamMinimal26Packages.elvis-erlang
- beamMinimal26Packages.erlang-ls
- beamMinimal26Packages.lfe (beamMinimal26Packages.lfe_2_1)
- beamMinimal26Packages.pc
- beamMinimal26Packages.rebar3-nix
- beamMinimal26Packages.rebar3-proper
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.erlang-ls
- beamMinimal27Packages.lfe (beamMinimal27Packages.lfe_2_1)
- beamMinimal27Packages.pc
- beamMinimal27Packages.rebar3-nix
- beamMinimal27Packages.rebar3-proper
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- ejabberd
- mobilizon
- pinchflat
- pleroma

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
