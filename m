From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] erlang: 29.1 -> 29.1.1, 28.5.0.6 -> 28.5.0.7, 27.3.4.17 -> 27.3.4.18
Date: Thu, 24 Sep 2026 16:03:33 +0000
Message-ID: <565953.c5817660556@nixpkgs.nixlore.dev>
In-Reply-To: <565953@nixpkgs.nixlore.dev>
References: <565953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565953#issuecomment-5817660556
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565953 --additional-package pleroma.tests --additional-package mobilizon.tests --additional-package plausible.tests --additional-package ejabberd.tests`
Commit: `4b382aa2edb6fe8f1a4149f9ba247477b4c7a898`

---
### `x86_64-linux`

  ⏩ 4 packages marked as broken and skipped:

- firezone-server
- firezone-server-api
- firezone-server-domain
- firezone-server-web

  ✅ 4 tests built:

- plausible.tests.plausible
- mobilizon.tests.mobilizon
- ejabberd.tests.ejabberd
- pleroma.tests.pleroma

  ✅ 121 packages built:

- akkoma
- elixir_1_17 (beam27Packages.elixir_1_17)
- elixir (beam27Packages.elixir, elixir_1_18)
- elixir-ls (beam27Packages.elixir-ls)
- beam27Packages.elvis-erlang
- erlang_27 (beam27Packages.erlang)
- beam27Packages.erlfmt
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.expert
- beam27Packages.hex
- lfe (beam27Packages.lfe)
- beam27Packages.pc
- beam27Packages.rebar
- beam27Packages.rebar3
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- beam27Packages.webdriver
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- elixir_1_19 (beam28Packages.elixir_1_19)
- beam28Packages.elixir_1_20
- elvis-erlang (beam28Packages.elvis-erlang)
- erlang (beam28Packages.erlang, erlang_28)
- erlfmt (beam28Packages.erlfmt)
- beam27Packages.elixir_1_20
- beam27Packages.livebook
- beam28Packages.hex
- beam28Packages.expert
- beam28Packages.pc
- rebar (beam28Packages.rebar)
- rebar3 (beam28Packages.rebar3)
- beam28Packages.livebook
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam29Packages.elixir-ls
- beam29Packages.elixir_1_20
- beam29Packages.elvis-erlang
- beam29Packages.erlang
- beam29Packages.erlfmt
- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.hex
- beam28Packages.webdriver
- beam29Packages.livebook
- beam29Packages.rebar
- beam29Packages.rebar3
- beam29Packages.rebar3-nix
- beam29Packages.rebar3-proper
- beam29Packages.webdriver
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beamMinimal27Packages.elixir-ls
- beamMinimal27Packages.elixir_1_17
- beamMinimal27Packages.elixir_1_19
- beamMinimal27Packages.elixir_1_20
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.erlang
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.expert
- beamMinimal27Packages.hex
- beamMinimal27Packages.lfe
- beamMinimal27Packages.livebook
- beamMinimal27Packages.pc
- beamMinimal27Packages.rebar
- beamMinimal27Packages.rebar3
- beamMinimal27Packages.rebar3-nix
- beamMinimal27Packages.rebar3-proper
- beamMinimal27Packages.webdriver
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elixir_1_20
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
- beamMinimal29Packages.elixir (beamMinimal29Packages.elixir_1_18)
- beamMinimal29Packages.elixir-ls
- beamMinimal29Packages.elixir_1_20
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.erlang
- beamMinimal29Packages.erlfmt
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.hex
- beamMinimal29Packages.livebook
- beamMinimal29Packages.pc
- beamMinimal29Packages.rebar
- beamMinimal29Packages.rebar3
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- beamMinimal29Packages.webdriver
- cl
- couchdb3
- beam29Packages.pc
- beam28Packages.ex_doc
- gleam
- mercury
- mix2nix
- ejabberd
- beam27Packages.elixir_1_19
- notmuch-bower
- beamMinimal28Packages.expert
- mobilizon
- plausible
- pinchflat
- protoc-gen-elixir
- rabbitmq-server
- tsung
- wings
- yaws
- pleroma

---
### `aarch64-linux`

  ⏩ 4 packages marked as broken and skipped:

- firezone-server
- firezone-server-api
- firezone-server-domain
- firezone-server-web

  ❌ 8 packages failed to build:

- beam29Packages.expert
- beam29Packages.livebook
- beam29Packages.rebar3
- beam29Packages.ex_doc
- plausible.tests.plausible
- mobilizon.tests.mobilizon
- ejabberd.tests.ejabberd
- pleroma.tests.pleroma

  ✅ 117 packages built:

- akkoma
- beam27Packages.elixir_1_19
- beam27Packages.elixir_1_20
- elixir_1_17 (beam27Packages.elixir_1_17)
- erlang_27 (beam27Packages.erlang)
- beam27Packages.erlfmt
- beam27Packages.elvis-erlang
- elixir (beam27Packages.elixir, elixir_1_18)
- beam27Packages.hex
- beam27Packages.expert
- beam27Packages.pc
- beam27Packages.rebar
- beam27Packages.rebar3
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.rebar3-proper
- beam27Packages.webdriver
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam27Packages.rebar3-nix
- elixir_1_19 (beam28Packages.elixir_1_19)
- beam28Packages.elixir_1_20
- elvis-erlang (beam28Packages.elvis-erlang)
- erlang (beam28Packages.erlang, erlang_28)
- erlfmt (beam28Packages.erlfmt)
- beam28Packages.ex_doc
- beam28Packages.expert
- beam28Packages.hex
- elixir-ls (beam27Packages.elixir-ls)
- beam28Packages.pc
- rebar (beam28Packages.rebar)
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam28Packages.elixir-ls
- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam28Packages.webdriver
- beam29Packages.elixir_1_20
- beam29Packages.elvis-erlang
- beam29Packages.erlang
- beam29Packages.erlfmt
- beam28Packages.livebook
- beam29Packages.hex
- beam29Packages.pc
- beam29Packages.rebar
- beam29Packages.rebar3-nix
- beam29Packages.rebar3-proper
- beam29Packages.webdriver
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beamMinimal27Packages.elixir-ls
- beamMinimal27Packages.elixir_1_17
- beamMinimal27Packages.elixir_1_19
- beamMinimal27Packages.elixir_1_20
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.erlang
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.expert
- beamMinimal27Packages.hex
- beam29Packages.elixir-ls
- beamMinimal27Packages.livebook
- beamMinimal27Packages.pc
- beamMinimal27Packages.rebar
- beamMinimal27Packages.rebar3
- beamMinimal27Packages.rebar3-nix
- beamMinimal27Packages.rebar3-proper
- beamMinimal27Packages.webdriver
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elixir_1_20
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.expert
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal28Packages.webdriver
- beamMinimal29Packages.elixir (beamMinimal29Packages.elixir_1_18)
- beamMinimal29Packages.elixir-ls
- beam27Packages.livebook
- beamMinimal29Packages.erlang
- beamMinimal29Packages.erlfmt
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.hex
- beamMinimal29Packages.livebook
- beamMinimal29Packages.pc
- beamMinimal29Packages.rebar
- beamMinimal29Packages.rebar3
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- beamMinimal29Packages.webdriver
- cl
- couchdb3
- lfe (beam27Packages.lfe)
- beamMinimal29Packages.elvis-erlang
- gleam
- mercury
- mix2nix
- ejabberd
- beamMinimal29Packages.elixir_1_20
- notmuch-bower
- beamMinimal27Packages.lfe
- plausible
- pinchflat
- mobilizon
- protoc-gen-elixir
- rabbitmq-server
- tsung
- wings
- yaws
- pleroma

---

Error logs: `aarch64-linux`

beam29Packages.expert
<pre>shrinking /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/erts-17.1/bin/epmd
shrinking /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/erts-17.1/bin/yielding_c_fun
shrinking /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/lib/runtime_tools-2.5/priv/lib/dyntrace.so
shrinking /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/lib/runtime_tools-2.5/priv/lib/trace_file_drv.so
shrinking /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/lib/runtime_tools-2.5/priv/lib/trace_ip_drv.so
shrinking /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/lib/crypto-5.10/priv/lib/crypto.so
shrinking /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/lib/crypto-5.10/priv/lib/crypto_callback.so
shrinking /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/lib/crypto-5.10/priv/lib/otp_test_engine.so
shrinking /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/lib/asn1-5.5.2/priv/lib/asn1rt_nif.so
checking for references to /build/ in /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5...
patching script interpreter paths in /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5
/nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/erts-17.1/bin/erl: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/pbjg9k27s3v1wp5s8c6pb23s0m69yjwz-bash-5.3p9/bin/sh&quot;
/nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/bin/start_expert: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/pbjg9k27s3v1wp5s8c6pb23s0m69yjwz-bash-5.3p9/bin/sh&quot;
/nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/bin/.expert-wrapped: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/pbjg9k27s3v1wp5s8c6pb23s0m69yjwz-bash-5.3p9/bin/sh&quot;
/nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/lib/xp_expert-0.1.5/priv/port_wrapper.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/pbjg9k27s3v1wp5s8c6pb23s0m69yjwz-bash-5.3p9/bin/bash&quot;
stripping (with command strip and flags -S -p) in  /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/lib /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/bin
removing files for Microsoft Windows
wrapping programs in /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/bin with their runtime deps
removing references to erlang in /nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/erts-17.1/bin/start
substituteStream() in derivation expert-0.1.5: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;/nix/store/x3m2g08hcxr7xgc68r64swjk8czi9rhv-expert-0.1.5/erts-17.1/bin/start&#x27;)</pre>

beam29Packages.livebook
<pre>    /nix/store/78dgg5r2hahsiv9zi5gzg6cis4a2xb98-livebook-0.19.9/bin/livebook

Running phase: fixupPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;fixupPhase&quot;}
shrinking RPATHs of ELF executables and libraries in /nix/store/78dgg5r2hahsiv9zi5gzg6cis4a2xb98-livebook-0.19.9
checking for references to /build/ in /nix/store/78dgg5r2hahsiv9zi5gzg6cis4a2xb98-livebook-0.19.9...
patching script interpreter paths in /nix/store/78dgg5r2hahsiv9zi5gzg6cis4a2xb98-livebook-0.19.9
/nix/store/78dgg5r2hahsiv9zi5gzg6cis4a2xb98-livebook-0.19.9/bin/warmup_apps: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/pbjg9k27s3v1wp5s8c6pb23s0m69yjwz-bash-5.3p9/bin/sh&quot;
/nix/store/78dgg5r2hahsiv9zi5gzg6cis4a2xb98-livebook-0.19.9/bin/.livebook-wrapped: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/pbjg9k27s3v1wp5s8c6pb23s0m69yjwz-bash-5.3p9/bin/sh&quot;
/nix/store/78dgg5r2hahsiv9zi5gzg6cis4a2xb98-livebook-0.19.9/bin/.server-wrapped: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/pbjg9k27s3v1wp5s8c6pb23s0m69yjwz-bash-5.3p9/bin/sh&quot;
stripping (with command strip and flags -S -p) in  /nix/store/78dgg5r2hahsiv9zi5gzg6cis4a2xb98-livebook-0.19.9/lib /nix/store/78dgg5r2hahsiv9zi5gzg6cis4a2xb98-livebook-0.19.9/bin
removing files for Microsoft Windows
wrapping programs in /nix/store/78dgg5r2hahsiv9zi5gzg6cis4a2xb98-livebook-0.19.9/bin with their runtime deps
Running phase: installCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installCheckPhase&quot;}
Executing versionCheckPhase
Successfully managed to find version 0.19.9 in the output of the command /nix/store/78dgg5r2hahsiv9zi5gzg6cis4a2xb98-livebook-0.19.9/bin/livebook version
livebook 0.19.9
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing</pre>

beam29Packages.rebar3
<pre>                &quot;rebar3 as &lt;profile1&gt;,&lt;profile2&gt;,... &lt;task1&gt;, &lt;task2&gt;, ...&quot;,
                [{profile,undefined,undefined,string,&quot;Profiles to run as.&quot;}],
                [default],
                default},
            {provider,app_discovery,rebar_prv_app_discovery,
                {[],[]},
                false,[],[],[],[],[],
                [default],
                default}],
           false}],
      []}]}
.............................
%%% rebar_uri_SUITE: ..
%%% rebar_utils_SUITE: .............................
%%% rebar_xref_SUITE: ....
EXPERIMENTAL: Writing retry specification at /build/source/_build/test/logs/retry.spec
              call rebar3 ct with &#x27;--retry&#x27; to re-run failing cases.
Failed 1 tests. Skipped 2 (2, 0) tests. Passed 648 tests.
Results written to &quot;/build/source/_build/test/logs/index.html&quot;.
Failures occurred running tests: 1</pre>

beam29Packages.ex_doc
<pre>     │
     └─ lib/makeup_c.ex:107:13

Generated makeup_c app
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Compiling 30 files (.ex)
Generated ex_doc app
Generated escript ex_doc with MIX_ENV=prod
Running phase: installPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installPhase&quot;}
Running phase: fixupPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;fixupPhase&quot;}
shrinking RPATHs of ELF executables and libraries in /nix/store/q3lk1h8144kdq5f6gx70h81x6vmb9zn2-ex_doc-0.40.3
checking for references to /build/ in /nix/store/q3lk1h8144kdq5f6gx70h81x6vmb9zn2-ex_doc-0.40.3...
patching script interpreter paths in /nix/store/q3lk1h8144kdq5f6gx70h81x6vmb9zn2-ex_doc-0.40.3
/nix/store/q3lk1h8144kdq5f6gx70h81x6vmb9zn2-ex_doc-0.40.3/bin/ex_doc: interpreter directive changed from &quot;#! /usr/bin/env escript&quot; to &quot;/nix/store/7xilhdzfiwdy43l07kvd5ljpcc205vwa-erlang-29.1.1/bin/escript&quot;
stripping (with command strip and flags -S -p) in  /nix/store/q3lk1h8144kdq5f6gx70h81x6vmb9zn2-ex_doc-0.40.3/bin
removing files for Microsoft Windows
wrapping programs in /nix/store/q3lk1h8144kdq5f6gx70h81x6vmb9zn2-ex_doc-0.40.3/bin with their runtime deps</pre>

plausible.tests.plausible
<pre>machine # [ 3111.089685] clickhouse-server[760]: 2026.09.24 16:02:46.537714 [ 1191 ] {BgSchPool::4e92ca0d-a222-4ba2-b6e1-40153a5cc410} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3111.785110] clickhouse-server[760]: 2026.09.24 16:02:47.247543 [ 1191 ] {BgSchPool::3d72bffe-f841-43c0-badc-937732b3bd68} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3113.721672] clickhouse-server[760]: 2026.09.24 16:02:49.139787 [ 1258 ] {BgSchPool::232c61f3-7736-47a1-be10-938a60b5de64} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine: Guest root shell did not produce any data yet...
machine:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
machine # [ 3116.120181] clickhouse-server[760]: 2026.09.24 16:02:51.473312 [ 1089 ] {BgSchPool::aec62d3b-624c-42d7-95f1-3a105e3711e4} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3116.393743] clickhouse-server[760]: 2026.09.24 16:02:51.894481 [ 1089 ] {BgSchPool::c29faeeb-a422-43e0-a9ba-26121d7c65a8} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3117.965233] clickhouse-server[760]: 2026.09.24 16:02:53.223958 [ 1326 ] {BgSchPool::d12537e1-19e0-449a-9a6a-48fcd016fd08} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3120.396084] clickhouse-server[760]: 2026.09.24 16:02:55.784101 [ 1046 ] {BgSchPool::9147106c-f282-4fe7-b983-002d3941e79d} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3123.241859] clickhouse-server[760]: 2026.09.24 16:02:58.447544 [ 1067 ] {BgSchPool::a1d1291c-f8b7-429f-9374-91ef22922974} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3125.565485] clickhouse-server[760]: 2026.09.24 16:03:00.838720 [ 1067 ] {BgSchPool::6e0785e1-8f34-4e93-8b3e-cee8673c1fb3} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3126.897012] clickhouse-server[760]: 2026.09.24 16:03:02.373076 [ 1214 ] {BgSchPool::0891c26b-4f2b-4b35-9869-92dc37127ab2} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3127.201913] clickhouse-server[760]: 2026.09.24 16:03:02.702718 [ 1214 ] {BgSchPool::5d06b65d-ca54-43c4-921b-6646cccf7b3a} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
machine # [ 3135.523024] clickhouse-server[760]: 2026.09.24 16:03:11.003937 [ 1362 ] {BgSchPool::b170a9b2-d536-48af-b4c3-6b99f98f6e5d} &lt;Warning&gt; MergeMutateSelectedEntry: MergeMutateSelectedEntry was not finalized, the finalization will happen in the destructor
timeout reached; test terminating...
kill QemuMachine (pid 13)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/76jq0mngg7m8zv5yjz1qgg0xspzi8x2w-python3-3.13.15/bin/python3.13)
cleanup
kill QemuMachine (pid 13)
Terminated                 /nix/store/kxz12vdjx9z6rjml3bmy9hrav3gxsvms-nixos-test-driver-plausible/bin/nixos-test-driver -o $out</pre>

mobilizon.tests.mobilizon
<pre>server # [ 3453.439007] mobilizon[999]: 15:55:00.780 [info] {&quot;source&quot;:&quot;oban&quot;,&quot;duration&quot;:209,&quot;event&quot;:&quot;plugin:stop&quot;,&quot;plugin&quot;:&quot;Oban.Plugins.Cron&quot;,&quot;jobs&quot;:[]}
server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
server # [ 3474.614806] mobilizon[999]: 15:55:21.956 [info] {&quot;source&quot;:&quot;oban&quot;,&quot;duration&quot;:386,&quot;event&quot;:&quot;plugin:stop&quot;,&quot;plugin&quot;:&quot;Oban.Plugins.Pruner&quot;,&quot;pruned_count&quot;:0}
server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
server # [ 3504.615977] mobilizon[999]: 15:55:51.957 [info] {&quot;source&quot;:&quot;oban&quot;,&quot;duration&quot;:473,&quot;event&quot;:&quot;plugin:stop&quot;,&quot;plugin&quot;:&quot;Oban.Plugins.Pruner&quot;,&quot;pruned_count&quot;:0}
server # [ 3504.904743] postgres[798]: [798] LOG:  checkpoint starting: time
server # [ 3504.954397] postgres[798]: [798] LOG:  checkpoint complete: wrote 1 buffers (0.0%); 0 WAL file(s) added, 0 removed, 0 recycled; write=0.009 s, sync=0.003 s, total=0.050 s; sync files=1, longest=0.003 s, average=0.003 s; distance=4 kB, estimate=9817 kB; lsn=0/254AED8, redo lsn=0/254AE80
server # [ 3513.441907] mobilizon[999]: 15:56:00.783 [info] {&quot;source&quot;:&quot;oban&quot;,&quot;duration&quot;:1654,&quot;event&quot;:&quot;plugin:stop&quot;,&quot;plugin&quot;:&quot;Oban.Plugins.Cron&quot;,&quot;jobs&quot;:[]}
server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
server # [ 3534.616739] mobilizon[999]: 15:56:21.958 [info] {&quot;source&quot;:&quot;oban&quot;,&quot;duration&quot;:384,&quot;event&quot;:&quot;plugin:stop&quot;,&quot;plugin&quot;:&quot;Oban.Plugins.Pruner&quot;,&quot;pruned_count&quot;:0}
timeout reached; test terminating...
kill QemuMachine (pid 12)
server # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/76jq0mngg7m8zv5yjz1qgg0xspzi8x2w-python3-3.13.15/bin/python3.13)
cleanup
kill QemuMachine (pid 12)
(finished: cleanup, in 0.12 seconds)
Terminated                 /nix/store/jhqpzr7qmyfaj7bjdlyqhp1317ci6dc4-nixos-test-driver-mobilizon/bin/nixos-test-driver -o $out</pre>

ejabberd.tests.ejabberd
<pre>server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
server: Guest root shell did not produce any data yet...
server:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
timeout reached; test terminating...
kill QemuMachine (pid 12)
server # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/76jq0mngg7m8zv5yjz1qgg0xspzi8x2w-python3-3.13.15/bin/python3.13)
cleanup
kill QemuMachine (pid 12)
Terminated                 /nix/store/h0vi0y6svjxmki7y6kyqybl6ypyvwj34-nixos-test-driver-ejabberd/bin/nixos-test-driver -o $out</pre>

pleroma.tests.pleroma
<pre>pleroma: Guest root shell did not produce any data yet...
pleroma:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
pleroma: Guest root shell did not produce any data yet...
pleroma:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
pleroma: Guest root shell did not produce any data yet...
pleroma:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
pleroma: Guest root shell did not produce any data yet...
pleroma:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
pleroma: Guest root shell did not produce any data yet...
pleroma:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
pleroma: Guest root shell did not produce any data yet...
pleroma:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
pleroma: Guest root shell did not produce any data yet...
pleroma:   To debug, enter the VM and run &#x27;systemctl status backdoor.service&#x27;.
timeout reached; test terminating...
kill QemuMachine (pid 12)
pleroma # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/76jq0mngg7m8zv5yjz1qgg0xspzi8x2w-python3-3.13.15/bin/python3.13)
cleanup
kill QemuMachine (pid 12)
Terminated                 /nix/store/zr7fbxia1b32p9q3x23lgqvvjfmm833x-nixos-test-driver-pleroma/bin/nixos-test-driver -o $out</pre>
