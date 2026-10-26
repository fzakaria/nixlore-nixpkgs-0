From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.rebar3: 3.27.3 -> 3.28.0
Date: Mon, 26 Oct 2026 03:26:40 +0000
Message-ID: <579064.c6407543644@nixpkgs.nixlore.dev>
In-Reply-To: <579064@nixpkgs.nixlore.dev>
References: <579064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579064#issuecomment-6407543644
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 579064`
Commit: `4c443fc2ac7be811202ae402528331cc43e679e9`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- pinchflat

  ❌ 36 packages failed to build:

- rebar3 (beam28Packages.rebar3)
- beam28Packages.expert
- beam28Packages.livebook
- beam28Packages.ex_doc
- beam29Packages.rebar3
- beam29Packages.ex_doc
- beam27Packages.rebar3
- beam27Packages.livebook
- beamMinimal27Packages.rebar3
- beamMinimal27Packages.ex_doc
- beam29Packages.expert
- beam29Packages.livebook
- beam27Packages.expert
- beamMinimal28Packages.rebar3
- beamMinimal27Packages.livebook
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.ex_doc
- beam27Packages.ex_doc
- beamMinimal27Packages.expert
- beamMinimal28Packages.expert
- beamMinimal29Packages.rebar3
- firezone-server (firezone-server-domain)
- firezone-server-web
- firezone-server-api
- cl
- beamMinimal29Packages.livebook
- wings
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- pinchflat-ngx
- plausible
- paseo-relay
- protoc-gen-elixir
- mobilizon
- infer
- pleroma

  ✅ 38 packages built:

- akkoma
- beam27Packages.pc
- erlfmt (beam28Packages.erlfmt)
- beam27Packages.erlfmt
- beam29Packages.erlfmt
- beam27Packages.rebar3-proper
- beam27Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam29Packages.pc
- beam29Packages.rebar3-proper
- beam28Packages.pc
- beamMinimal27Packages.erlfmt
- beam28Packages.rebar3-nix
- beam29Packages.rebar3-nix
- beamMinimal27Packages.pc
- beam27Packages.elvis-erlang
- beamMinimal27Packages.rebar3-proper
- beamMinimal27Packages.rebar3-nix
- elvis-erlang (beam28Packages.elvis-erlang)
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.erlfmt
- beam29Packages.elvis-erlang
- beamMinimal29Packages.pc
- beamMinimal28Packages.rebar3-proper
- beamMinimal29Packages.rebar3-nix
- beamMinimal28Packages.lfe
- beam29Packages.lfe
- beamMinimal27Packages.elvis-erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- beam27Packages.lfe
- beamMinimal29Packages.lfe
- beamMinimal27Packages.lfe
- beamMinimal28Packages.pc
- beam28Packages.lfe
- beamMinimal28Packages.elvis-erlang
- ejabberd

---

Error logs: `x86_64-linux`

rebar3
<pre>%%% rebar_utils_SUITE ==&gt; {function_clause,
    [{pubkey_os_cacerts,conv_error_reason,
         [no_cacerts_found],
         [{file,&quot;pubkey_os_cacerts.erl&quot;},{line,301}]},
     {pubkey_os_cacerts,get,0,[{file,&quot;pubkey_os_cacerts.erl&quot;},{line,56}]},
     {rebar_utils_SUITE,ssl_opts_custom_cacerts_path,1,
         [{file,&quot;/build/source/apps/rebar/test/rebar_utils_SUITE.erl&quot;},
          {line,409}]},
     {test_server,ts_tc,3,[{file,&quot;test_server.erl&quot;},{line,1796}]},
     {test_server,run_test_case_eval1,6,
         [{file,&quot;test_server.erl&quot;},{line,1305}]},
     {test_server,run_test_case_eval,9,
         [{file,&quot;test_server.erl&quot;},{line,1237}]}]}

%%% rebar_xref_SUITE: .....
EXPERIMENTAL: Writing retry specification at /build/source/_build/test/logs/retry.spec
              call rebar3 ct with &#x27;--retry&#x27; to re-run failing cases.
Failed 3 tests. Skipped 3 (3, 0) tests. Passed 659 tests.
Results written to &quot;/build/source/_build/test/logs/index.html&quot;.
Failures occurred running tests: 3</pre>

beam29Packages.rebar3
<pre>%%% rebar_utils_SUITE ==&gt; ssl_opts_custom_cacerts_path: FAILED
%%% rebar_utils_SUITE ==&gt; {{failed_load_cacerts,no_cacerts_found},
 [{pubkey_os_cacerts,get,0,
                     [{file,&quot;pubkey_os_cacerts.erl&quot;},
                      {line,55},
                      {error_info,#{cause =&gt; no_cacerts_found,
                                    module =&gt; pubkey_os_cacerts}}]},
  {rebar_utils_SUITE,ssl_opts_custom_cacerts_path,1,
                     [{file,&quot;/build/source/apps/rebar/test/rebar_utils_SUITE.erl&quot;},
                      {line,409}]},
  {test_server,ts_tc,3,[{file,&quot;test_server.erl&quot;},{line,1799}]},
  {test_server,run_test_case_eval1,6,[{file,&quot;test_server.erl&quot;},{line,1308}]},
  {test_server,run_test_case_eval,9,[{file,&quot;test_server.erl&quot;},{line,1240}]}]}

%%% rebar_xref_SUITE: ....
EXPERIMENTAL: Writing retry specification at /build/source/_build/test/logs/retry.spec
              call rebar3 ct with &#x27;--retry&#x27; to re-run failing cases.
Failed 3 tests. Skipped 3 (3, 0) tests. Passed 658 tests.
Results written to &quot;/build/source/_build/test/logs/index.html&quot;.
Failures occurred running tests: 3</pre>

beam27Packages.rebar3
<pre>%%% rebar_utils_SUITE ==&gt; {function_clause,
    [{pubkey_os_cacerts,conv_error_reason,
         [no_cacerts_found],
         [{file,&quot;pubkey_os_cacerts.erl&quot;},{line,291}]},
     {pubkey_os_cacerts,get,0,[{file,&quot;pubkey_os_cacerts.erl&quot;},{line,54}]},
     {rebar_utils_SUITE,ssl_opts_custom_cacerts_path,1,
         [{file,&quot;/build/source/apps/rebar/test/rebar_utils_SUITE.erl&quot;},
          {line,409}]},
     {test_server,ts_tc,3,[{file,&quot;test_server.erl&quot;},{line,1794}]},
     {test_server,run_test_case_eval1,6,
         [{file,&quot;test_server.erl&quot;},{line,1303}]},
     {test_server,run_test_case_eval,9,
         [{file,&quot;test_server.erl&quot;},{line,1235}]}]}

%%% rebar_xref_SUITE: .....
EXPERIMENTAL: Writing retry specification at /build/source/_build/test/logs/retry.spec
              call rebar3 ct with &#x27;--retry&#x27; to re-run failing cases.
Failed 3 tests. Skipped 3 (3, 0) tests. Passed 659 tests.
Results written to &quot;/build/source/_build/test/logs/index.html&quot;.
Failures occurred running tests: 3</pre>
