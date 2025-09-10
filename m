From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang_26: 26.2.5.14 -> 26.2.5.15, erlang_27: 27.3.4.2 -> 27.3.4.3, erlang_28: 28.0.2 -> 28.0.3
Date: Wed, 10 Sep 2025 20:54:57 +0000
Message-ID: <441829.c3276517924@nixpkgs.nixlore.dev>
In-Reply-To: <441829@nixpkgs.nixlore.dev>
References: <441829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441829#issuecomment-3276517924
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441829`
Commit: `0095c1d3c38ea25dd526618f5d917af0a57a0e71`

---
### `aarch64-linux`

  :x: 10 packages failed to build:

- beam28Packages.elvis-erlang
- beam28Packages.erlang-ls
- beam28Packages.pc
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlang-ls
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper

  :white_check_mark: 125 packages built:

- akkoma
- beam26Packages.elixir (beam26Packages.elixir_1_18)
- beam26Packages.elixir-ls
- elixir_1_14 (beam26Packages.elixir_1_14)
- elixir_1_15 (beam26Packages.elixir_1_15)
- elixir_1_16 (beam26Packages.elixir_1_16)
- beam26Packages.elixir_1_17
- beam26Packages.elixir_1_19
- beam26Packages.elvis-erlang
- erlang_26 (beam26Packages.erlang)
- beam26Packages.erlang-ls
- beam26Packages.erlfmt
- beam26Packages.ex_doc
- beam26Packages.hex
- beam26Packages.lfe (beam26Packages.lfe_2_1)
- beam26Packages.livebook
- beam26Packages.pc
- beam26Packages.rebar
- beam26Packages.rebar3
- beam26Packages.rebar3-nix
- beam26Packages.rebar3-proper
- beam26Packages.webdriver
- elixir (beam27Packages.elixir, elixir_1_18)
- elixir-ls (beam27Packages.elixir-ls)
- elixir_1_17 (beam27Packages.elixir_1_17)
- elixir_1_19 (beam27Packages.elixir_1_19)
- elvis-erlang (beam27Packages.elvis-erlang)
- erlang (beam27Packages.erlang, erlang_27)
- erlang-ls (beam27Packages.erlang-ls)
- erlfmt (beam27Packages.erlfmt)
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.hex
- lfe (beam27Packages.lfe, lfe_2_1)
- beam27Packages.livebook
- beam27Packages.pc
- rebar (beam27Packages.rebar)
- rebar3 (beam27Packages.rebar3)
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- beam27Packages.webdriver
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- beam28Packages.elixir_1_19
- erlang_28 (beam28Packages.erlang)
- beam28Packages.erlfmt
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.livebook
- beam28Packages.rebar
- beam28Packages.rebar3
- beam28Packages.webdriver
- beamMinimal26Packages.elixir (beamMinimal26Packages.elixir_1_18)
- beamMinimal26Packages.elixir-ls
- beamMinimal26Packages.elixir_1_14
- beamMinimal26Packages.elixir_1_15
- beamMinimal26Packages.elixir_1_16
- beamMinimal26Packages.elixir_1_17
- beamMinimal26Packages.elixir_1_19
- beamMinimal26Packages.elvis-erlang
- beamMinimal26Packages.erlang
- beamMinimal26Packages.erlang-ls
- beamMinimal26Packages.erlfmt
- beamMinimal26Packages.ex_doc
- beamMinimal26Packages.hex
- beamMinimal26Packages.lfe (beamMinimal26Packages.lfe_2_1)
- beamMinimal26Packages.livebook
- beamMinimal26Packages.pc
- beamMinimal26Packages.rebar
- beamMinimal26Packages.rebar3
- beamMinimal26Packages.rebar3-nix
- beamMinimal26Packages.rebar3-proper
- beamMinimal26Packages.webdriver
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beamMinimal27Packages.elixir-ls
- beamMinimal27Packages.elixir_1_17
- beamMinimal27Packages.elixir_1_19
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.erlang
- beamMinimal27Packages.erlang-ls
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.hex
- beamMinimal27Packages.lfe (beamMinimal27Packages.lfe_2_1)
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
- beamMinimal28Packages.erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.rebar
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.webdriver
- cl
- couchdb3
- ejabberd
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- gleam
- lexical
- mercury
- mix2nix
- mobilizon
- next-ls
- notmuch-bower
- pinchflat
- plausible
- pleroma
- protoc-gen-elixir
- rabbitmq-server
- rabbitmq-server.doc
- rabbitmq-server.man
- sonic-pi
- tsung
- wings
- yaws

---
### `aarch64-darwin`

  :x: 11 packages failed to build:

- beam28Packages.elvis-erlang
- beam28Packages.erlang-ls
- beam28Packages.pc
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlang-ls
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- couchdb3

  :white_check_mark: 115 packages built:

- akkoma
- beam26Packages.elixir (beam26Packages.elixir_1_18)
- beam26Packages.elixir-ls
- elixir_1_14 (beam26Packages.elixir_1_14)
- elixir_1_15 (beam26Packages.elixir_1_15)
- elixir_1_16 (beam26Packages.elixir_1_16)
- beam26Packages.elixir_1_17
- beam26Packages.elixir_1_19
- beam26Packages.elvis-erlang
- erlang_26 (beam26Packages.erlang)
- beam26Packages.erlang-ls
- beam26Packages.erlfmt
- beam26Packages.ex_doc
- beam26Packages.hex
- beam26Packages.lfe (beam26Packages.lfe_2_1)
- beam26Packages.livebook
- beam26Packages.pc
- beam26Packages.rebar
- beam26Packages.rebar3
- beam26Packages.rebar3-nix
- beam26Packages.rebar3-proper
- beam26Packages.webdriver
- elixir (beam27Packages.elixir, elixir_1_18)
- elixir-ls (beam27Packages.elixir-ls)
- elixir_1_17 (beam27Packages.elixir_1_17)
- elixir_1_19 (beam27Packages.elixir_1_19)
- elvis-erlang (beam27Packages.elvis-erlang)
- erlang (beam27Packages.erlang, erlang_27)
- erlang-ls (beam27Packages.erlang-ls)
- erlfmt (beam27Packages.erlfmt)
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.hex
- lfe (beam27Packages.lfe, lfe_2_1)
- beam27Packages.livebook
- beam27Packages.pc
- rebar (beam27Packages.rebar)
- rebar3 (beam27Packages.rebar3)
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- beam27Packages.webdriver
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- beam28Packages.elixir_1_19
- erlang_28 (beam28Packages.erlang)
- beam28Packages.erlfmt
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.livebook
- beam28Packages.rebar
- beam28Packages.rebar3
- beam28Packages.webdriver
- beamMinimal26Packages.elixir (beamMinimal26Packages.elixir_1_18)
- beamMinimal26Packages.elixir-ls
- beamMinimal26Packages.elixir_1_14
- beamMinimal26Packages.elixir_1_15
- beamMinimal26Packages.elixir_1_16
- beamMinimal26Packages.elixir_1_17
- beamMinimal26Packages.elixir_1_19
- beamMinimal26Packages.elvis-erlang
- beamMinimal26Packages.erlang
- beamMinimal26Packages.erlang-ls
- beamMinimal26Packages.erlfmt
- beamMinimal26Packages.ex_doc
- beamMinimal26Packages.hex
- beamMinimal26Packages.lfe (beamMinimal26Packages.lfe_2_1)
- beamMinimal26Packages.livebook
- beamMinimal26Packages.pc
- beamMinimal26Packages.rebar
- beamMinimal26Packages.rebar3
- beamMinimal26Packages.rebar3-nix
- beamMinimal26Packages.rebar3-proper
- beamMinimal26Packages.webdriver
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beamMinimal27Packages.elixir-ls
- beamMinimal27Packages.elixir_1_17
- beamMinimal27Packages.elixir_1_19
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.erlang
- beamMinimal27Packages.erlang-ls
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.hex
- beamMinimal27Packages.lfe (beamMinimal27Packages.lfe_2_1)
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
- beamMinimal28Packages.erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.rebar
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.webdriver
- gleam
- lexical
- mercury
- mix2nix
- mobilizon
- next-ls
- pinchflat
- plausible
- pleroma
- protoc-gen-elixir
- rabbitmq-server
- rabbitmq-server.doc
- rabbitmq-server.man
- tsung

---

Error logs: `aarch64-linux`

beam28Packages.pc
<pre>https://cache.nixos.org/dj4dkdaznaybxvzcds7kpxi7vrm2w5fz.narinfo
https://cache.junco.dev/v4/dj4dkdaznaybxvzcds7kpxi7vrm2w5fz.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/33ykvjjfa5kashvsdz51jag1d266pdsd-pc-1.15.0
source root is pc-1.15.0
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
===&gt; Uncaught error in rebar_core. Run with DIAGNOSTIC=1 to see stacktrace or consult rebar3.crashdump
===&gt; When submitting a bug report, please include the output of `rebar3 report &quot;your command&quot;`
</pre>

beam28Packages.rebar3-nix
<pre>https://cache.nixos.org/czxjks7ir3k5y009x7n56yav7d0bjrhk.narinfo
https://cache.junco.dev/v4/czxjks7ir3k5y009x7n56yav7d0bjrhk.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/s6w2lxp859laqrnqibkyh3yp4dabl7rc-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
===&gt; Uncaught error in rebar_core. Run with DIAGNOSTIC=1 to see stacktrace or consult rebar3.crashdump
===&gt; When submitting a bug report, please include the output of `rebar3 report &quot;your command&quot;`
</pre>

beam28Packages.rebar3-proper
<pre>https://cache.nixos.org/1m5x5a6aij09pfvypdn74cjf6sgyhra4.narinfo
https://cache.junco.dev/v4/1m5x5a6aij09pfvypdn74cjf6sgyhra4.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/fvg2wdrph2vmxcybm2h1sw09cf36vkqd-rebar3_proper-0.12.1
source root is rebar3_proper-0.12.1
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
===&gt; Uncaught error in rebar_core. Run with DIAGNOSTIC=1 to see stacktrace or consult rebar3.crashdump
===&gt; When submitting a bug report, please include the output of `rebar3 report &quot;your command&quot;`
</pre>

beamMinimal28Packages.pc
<pre>https://cache.nixos.org/7237han2zp094s8681gbkmfn94r9wigg.narinfo
https://cache.junco.dev/v4/7237han2zp094s8681gbkmfn94r9wigg.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/33ykvjjfa5kashvsdz51jag1d266pdsd-pc-1.15.0
source root is pc-1.15.0
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
===&gt; Uncaught error in rebar_core. Run with DIAGNOSTIC=1 to see stacktrace or consult rebar3.crashdump
===&gt; When submitting a bug report, please include the output of `rebar3 report &quot;your command&quot;`
</pre>

beamMinimal28Packages.rebar3-nix
<pre>https://cache.nixos.org/q043fafgiizpf2jgwcd3wk9n2rk0yinn.narinfo
https://cache.junco.dev/v4/q043fafgiizpf2jgwcd3wk9n2rk0yinn.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/s6w2lxp859laqrnqibkyh3yp4dabl7rc-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
===&gt; Uncaught error in rebar_core. Run with DIAGNOSTIC=1 to see stacktrace or consult rebar3.crashdump
===&gt; When submitting a bug report, please include the output of `rebar3 report &quot;your command&quot;`
</pre>

beamMinimal28Packages.rebar3-proper
<pre>https://cache.nixos.org/gig04a7qd0kq23f55qhmz0hn93lkix2y.narinfo
https://cache.junco.dev/v4/gig04a7qd0kq23f55qhmz0hn93lkix2y.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/fvg2wdrph2vmxcybm2h1sw09cf36vkqd-rebar3_proper-0.12.1
source root is rebar3_proper-0.12.1
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
===&gt; Uncaught error in rebar_core. Run with DIAGNOSTIC=1 to see stacktrace or consult rebar3.crashdump
===&gt; When submitting a bug report, please include the output of `rebar3 report &quot;your command&quot;`
</pre>

---

Error logs: `aarch64-darwin`

beam28Packages.pc
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/41lbk9ybr9mx085f9nbly7m5qsxbbwdy-pc-1.15.0
source root is pc-1.15.0
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
===&gt; Uncaught error in rebar_core. Run with DIAGNOSTIC=1 to see stacktrace or consult rebar3.crashdump
===&gt; When submitting a bug report, please include the output of `rebar3 report &quot;your command&quot;`
</pre>

beam28Packages.rebar3-nix
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/s6w2lxp859laqrnqibkyh3yp4dabl7rc-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
===&gt; Uncaught error in rebar_core. Run with DIAGNOSTIC=1 to see stacktrace or consult rebar3.crashdump
===&gt; When submitting a bug report, please include the output of `rebar3 report &quot;your command&quot;`
</pre>

beam28Packages.rebar3-proper
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/xv68033v4i0w934fqvqvncwhjhj6wnxb-rebar3_proper-0.12.1
source root is rebar3_proper-0.12.1
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
===&gt; Uncaught error in rebar_core. Run with DIAGNOSTIC=1 to see stacktrace or consult rebar3.crashdump
===&gt; When submitting a bug report, please include the output of `rebar3 report &quot;your command&quot;`
</pre>

couchdb3
<pre>Compiled src/couch_totp.erl
Compiled src/couch_ejson_compare.erl
Compiled src/couch_stream.erl
Compiled src/couch_httpd_db.erl
Compiled src/couch_bt_engine_header.erl
Compiled src/couch_app.erl
Compiled src/couch_httpd_misc_handlers.erl
Compiled src/couch_base32.erl
Compiled src/couch_db_engine.erl
Compiled src/couch_doc.erl
Compiled src/couch_changes.erl
Compiled src/couch_native_process.erl
Compiling priv/couch_ejson_compare/couch_ejson_compare.c
Compiling /nix/var/nix/builds/nix-build-couchdb-3.5.0.drv-66667-3805886295/apache-couchdb-3.5.0/src/couch/priv/couch_cfile/couch_cfile.c
/nix/var/nix/builds/nix-build-couchdb-3.5.0.drv-66667-3805886295/apache-couchdb-3.5.0/src/couch/priv/couch_cfile/couch_cfile.c:201:8: error: call to undeclared function &#x27;fdatasync&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  201 |     if(fdatasync(fd) &lt; 0) {
      |        ^
1 error generated.
ERROR: compile failed while processing /nix/var/nix/builds/nix-build-couchdb-3.5.0.drv-66667-3805886295/apache-couchdb-3.5.0/src/couch: rebar_abort
make: *** [Makefile:125: couch] Error 1</pre>
