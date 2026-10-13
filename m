From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] beamPackages.rebar3: 3.27.0 -> 3.27.1
Date: Tue, 13 Oct 2026 18:19:26 +0000
Message-ID: <573691.c6152224708@nixpkgs.nixlore.dev>
In-Reply-To: <573691@nixpkgs.nixlore.dev>
References: <573691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573691#issuecomment-6152224708
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573691`
Commit: `708b5ac6e672693dd2b3744df40268c8d48e5447`

---
### `x86_64-linux`

  ⏩ 4 packages marked as broken and skipped:

- firezone-server
- firezone-server-api
- firezone-server-domain
- firezone-server-web

  ✅ 65 packages built:

- akkoma
- beam27Packages.expert
- beam27Packages.livebook
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.rebar3
- beam27Packages.erlfmt
- beam27Packages.rebar3-proper
- beam27Packages.elvis-erlang
- erlfmt (beam28Packages.erlfmt)
- beam28Packages.ex_doc
- beam28Packages.expert
- beam28Packages.livebook
- beam28Packages.pc
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam29Packages.elvis-erlang
- beam29Packages.erlfmt
- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.livebook
- beam29Packages.pc
- beam29Packages.rebar3
- beam29Packages.rebar3-nix
- beam29Packages.rebar3-proper
- beam27Packages.pc
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.expert
- beamMinimal27Packages.livebook
- beamMinimal27Packages.pc
- beamMinimal27Packages.rebar3
- beamMinimal27Packages.rebar3-nix
- beamMinimal27Packages.rebar3-proper
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.expert
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.erlfmt
- elvis-erlang (beam28Packages.elvis-erlang)
- beam27Packages.rebar3-nix
- lfe (beam27Packages.lfe)
- beamMinimal29Packages.pc
- beamMinimal29Packages.rebar3
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- cl
- ejabberd
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.livebook
- beamMinimal29Packages.expert
- beamMinimal27Packages.lfe
- protoc-gen-elixir
- wings
- plausible
- mobilizon
- pleroma
- pinchflat

---
### `aarch64-darwin`

  ❌ 8 packages failed to build:

- beam29Packages.expert
- beam29Packages.livebook
- beam29Packages.rebar3
- beam29Packages.ex_doc
- beamMinimal29Packages.rebar3
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.livebook
- beamMinimal29Packages.expert

  ✅ 54 packages built:

- akkoma
- beam27Packages.expert
- beam27Packages.livebook
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.rebar3
- beam27Packages.erlfmt
- beam27Packages.rebar3-proper
- beam27Packages.pc
- erlfmt (beam28Packages.erlfmt)
- beam28Packages.ex_doc
- beam28Packages.expert
- beam28Packages.livebook
- beam27Packages.elvis-erlang
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam29Packages.elvis-erlang
- beam29Packages.erlfmt
- lfe (beam27Packages.lfe)
- beam29Packages.pc
- beam29Packages.rebar3-nix
- beam29Packages.rebar3-proper
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.expert
- beamMinimal27Packages.lfe
- beamMinimal27Packages.livebook
- beamMinimal27Packages.pc
- beamMinimal27Packages.rebar3
- beamMinimal27Packages.rebar3-nix
- beamMinimal27Packages.rebar3-proper
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.ex_doc
- beam27Packages.rebar3-nix
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beam28Packages.pc
- beamMinimal29Packages.erlfmt
- beamMinimal29Packages.elvis-erlang
- elvis-erlang (beam28Packages.elvis-erlang)
- beamMinimal28Packages.expert
- beamMinimal29Packages.pc
- beamMinimal28Packages.pc
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- protoc-gen-elixir
- plausible
- mobilizon
- pleroma
- pinchflat

---

beam29Packages.rebar3
<pre>                     [{file,&quot;/nix/var/nix/builds/nix-69601-988522199/source/apps/rebar/test/mock_pkg_resource.erl&quot;},
                      {line,37}]},
  {rebar_plugins_SUITE,compile_plugins,1,
                       [{file,&quot;/nix/var/nix/builds/nix-69601-988522199/source/apps/rebar/test/rebar_plugins_SUITE.erl&quot;},
                        {line,65}]},
  {test_server,ts_tc,3,[{file,&quot;test_server.erl&quot;},{line,1799}]},
  {test_server,run_test_case_eval1,6,[{file,&quot;test_server.erl&quot;},{line,1308}]},
  {test_server,run_test_case_eval,9,[{file,&quot;test_server.erl&quot;},{line,1240}]}]}
............
%%% rebar_profiles_SUITE: .........................
%%% rebar_release_SUITE: .............
%%% rebar_resource_SUITE: ...
%%% rebar_semver_SUITE: ............
%%% rebar_src_dirs_SUITE: ............
%%% rebar_templater_SUITE: ..
%%% rebar_unlock_SUITE: ....
%%% rebar_upgrade_SUITE: ..............................................................
%%% rebar_uri_SUITE: ..
%%% rebar_utils_SUITE: .............................
%%% rebar_xref_SUITE: ...</pre>

beamMinimal29Packages.rebar3
<pre>  {test_server,ts_tc,3,[{file,&quot;test_server.erl&quot;},{line,1799}]},
  {test_server,run_test_case_eval1,6,[{file,&quot;test_server.erl&quot;},{line,1308}]},
  {test_server,run_test_case_eval,9,[{file,&quot;test_server.erl&quot;},{line,1240}]}]}
............
%%% rebar_profiles_SUITE: .........................
%%% rebar_release_SUITE: .............
%%% rebar_resource_SUITE: ...
%%% rebar_semver_SUITE: ............
%%% rebar_src_dirs_SUITE: ............
%%% rebar_templater_SUITE: ..
%%% rebar_unlock_SUITE: ....
%%% rebar_upgrade_SUITE: ..............................................................
%%% rebar_uri_SUITE: ..
%%% rebar_utils_SUITE: .............................
%%% rebar_xref_SUITE: ....
EXPERIMENTAL: Writing retry specification at /nix/var/nix/builds/nix-69601-988522197/source/_build/test/logs/retry.spec
              call rebar3 ct with &#x27;--retry&#x27; to re-run failing cases.
Failed 1 tests. Skipped 13 (3, 10) tests. Passed 648 tests.
Results written to &quot;/nix/var/nix/builds/nix-69601-988522197/source/_build/test/logs/index.html&quot;.
Failures occurred running tests: 11</pre>
