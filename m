From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] beamPackages.rebar3: 3.28.0 -> 3.28.1
Date: Tue, 08 Dec 2026 16:33:17 +0000
Message-ID: <599152.c7523643425@nixpkgs.nixlore.dev>
In-Reply-To: <599152@nixpkgs.nixlore.dev>
References: <599152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599152#issuecomment-7523643425
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599152`
Commit: `dc701088729778365d90401d077f2c31bca05252`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- pinchflat

  ❌ 4 packages failed to build:

- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.expert
- beamMinimal27Packages.livebook
- beamMinimal27Packages.rebar3

  ✅ 70 packages built:

- akkoma
- beam27Packages.elvis-erlang
- beam27Packages.erlfmt
- beam27Packages.ex_doc
- beam27Packages.expert
- beam27Packages.lfe
- beam27Packages.livebook
- beam27Packages.pc
- beam27Packages.rebar3
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- elvis-erlang (beam28Packages.elvis-erlang)
- erlfmt (beam28Packages.erlfmt)
- beam28Packages.ex_doc
- beam28Packages.expert
- beam28Packages.livebook
- beam28Packages.pc
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam29Packages.elvis-erlang
- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.lfe
- beam29Packages.livebook
- beam29Packages.pc
- beam29Packages.rebar3
- beam29Packages.rebar3-nix
- beam29Packages.rebar3-proper
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.lfe
- beamMinimal27Packages.pc
- beamMinimal27Packages.rebar3-nix
- beamMinimal27Packages.rebar3-proper
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.expert
- beamMinimal28Packages.lfe
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.erlfmt
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.lfe
- beamMinimal29Packages.livebook
- beamMinimal29Packages.pc
- beamMinimal29Packages.rebar3
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- cl
- ejabberd
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- beam28Packages.lfe
- beam29Packages.erlfmt
- paseo-relay
- infer
- plausible
- protoc-gen-elixir
- wings
- mobilizon
- pleroma
- pinchflat-ngx

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- pinchflat

  ✅ 67 packages built:

- akkoma
- beam27Packages.erlfmt
- beam27Packages.lfe
- beam27Packages.pc
- beam27Packages.rebar3
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- beam27Packages.elvis-erlang
- beam27Packages.livebook
- beam27Packages.ex_doc
- beam27Packages.expert
- erlfmt (beam28Packages.erlfmt)
- elvis-erlang (beam28Packages.elvis-erlang)
- beam28Packages.pc
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam29Packages.elvis-erlang
- beam29Packages.erlfmt
- beam28Packages.livebook
- beam29Packages.expert
- beam29Packages.lfe
- beam29Packages.livebook
- beam29Packages.pc
- beam29Packages.rebar3
- beam28Packages.lfe
- beam29Packages.rebar3-proper
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.expert
- beamMinimal27Packages.lfe
- beamMinimal27Packages.livebook
- beam28Packages.expert
- beamMinimal27Packages.rebar3
- beamMinimal27Packages.rebar3-nix
- beam29Packages.ex_doc
- beam28Packages.ex_doc
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.expert
- beamMinimal28Packages.lfe
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- beamMinimal27Packages.pc
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.erlfmt
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.lfe
- beamMinimal29Packages.livebook
- beam29Packages.rebar3-nix
- beamMinimal29Packages.pc
- beamMinimal29Packages.rebar3
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- paseo-relay
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.rebar3-proper
- beamMinimal27Packages.rebar3-proper
- protoc-gen-elixir
- plausible
- mobilizon
- pleroma
- pinchflat-ngx

---

beamMinimal27Packages.rebar3
<pre>                 [&quot;/build/source/_build/test/logs/ct_run.nonode@nohost.2026-12-08_15.52.55/lib.rebar.logs/run.2026-12-08_15.52.55/log_private/apps_dir1_359791/src/app1_107200.app.src&quot;,
                  &quot;/build/source/_build/test/logs/ct_run.nonode@nohost.2026-12-08_15.52.55/lib.rebar.logs/run.2026-12-08_15.52.55/log_private/apps_dir1_359791/src/app1_922450.app.src&quot;]}}}},
 [{rebar_src_dirs_SUITE,extra_src_dirs_at_root,1,
      [{file,&quot;/build/source/apps/rebar/test/rebar_src_dirs_SUITE.erl&quot;},
       {line,70}]},
  {test_server,ts_tc,3,[{file,&quot;test_server.erl&quot;},{line,1794}]},
  {test_server,run_test_case_eval1,6,[{file,&quot;test_server.erl&quot;},{line,1303}]},
  {test_server,run_test_case_eval,9,[{file,&quot;test_server.erl&quot;},{line,1235}]}]}
..........
%%% rebar_templater_SUITE: ..
%%% rebar_unlock_SUITE: ....
%%% rebar_upgrade_SUITE: ..............................................................
%%% rebar_uri_SUITE: ..
%%% rebar_utils_SUITE: ...............................
%%% rebar_xref_SUITE: .....
EXPERIMENTAL: Writing retry specification at /build/source/_build/test/logs/retry.spec
              call rebar3 ct with &#x27;--retry&#x27; to re-run failing cases.
Failed 1 tests. Skipped 3 (3, 0) tests. Passed 673 tests.
Results written to &quot;/build/source/_build/test/logs/index.html&quot;.
Failures occurred running tests: 1</pre>
