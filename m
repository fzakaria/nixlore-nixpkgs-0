From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: simplify generic builder and overriding
Date: Tue, 07 Oct 2025 19:00:03 +0000
Message-ID: <448033.c3378313900@nixpkgs.nixlore.dev>
In-Reply-To: <448033@nixpkgs.nixlore.dev>
References: <448033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448033#issuecomment-3378313900
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 448033 --additional-package pleroma.tests --additional-package mobilizon.tests --additional-package ejabberd.tests`
Commit: `8dd0372b6f2a5ff8c57889c4f1e10a9d5a053115`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- couchdb3

  :white_check_mark: 121 packages built:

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
- beamMinimal26Packages.elixir (beamMinimal26Packages.elixir_1_18)
- beamMinimal26Packages.elixir-ls
- beamMinimal26Packages.elixir_1_14
- beamMinimal26Packages.elixir_1_15
- beamMinimal26Packages.elixir_1_16
- beamMinimal26Packages.elixir_1_17
- beamMinimal26Packages.elixir_1_19
- beamMinimal26Packages.elvis-erlang
- beamMinimal26Packages.erlang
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
- ejabberd.tests.ejabberd
- gleam
- lexical
- mercury
- mix2nix
- mobilizon
- mobilizon.tests.mobilizon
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

Error logs: `aarch64-darwin`

couchdb3
<pre>Compiled src/couch_totp.erl
Compiled src/couch_ejson_compare.erl
Compiled src/couch_stream.erl
Compiled src/couch_bt_engine_header.erl
Compiled src/couch_httpd_misc_handlers.erl
Compiled src/couch_app.erl
Compiled src/couch_base32.erl
Compiled src/couch_httpd_db.erl
Compiled src/couch_doc.erl
Compiled src/couch_db_engine.erl
Compiled src/couch_changes.erl
Compiled src/couch_native_process.erl
Compiling priv/couch_ejson_compare/couch_ejson_compare.c
Compiling /nix/var/nix/builds/nix-13407-2629923570/apache-couchdb-3.5.0/src/couch/priv/couch_cfile/couch_cfile.c
/nix/var/nix/builds/nix-13407-2629923570/apache-couchdb-3.5.0/src/couch/priv/couch_cfile/couch_cfile.c:201:8: error: call to undeclared function &#x27;fdatasync&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  201 |     if(fdatasync(fd) &lt; 0) {
      |        ^
1 error generated.
ERROR: compile failed while processing /nix/var/nix/builds/nix-13407-2629923570/apache-couchdb-3.5.0/src/couch: rebar_abort
make: *** [Makefile:125: couch] Error 1</pre>

Opened https://github.com/NixOS/nixpkgs/pull/449571 for couchdb
