From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] erlang: 29.1.1 -> 29.1.2, 28.5.0.7 -> 28.5.0.8, 27.3.4.18 -> 27.3.4.19
Date: Wed, 14 Oct 2026 23:00:13 +0000
Message-ID: <574130.c6180368470@nixpkgs.nixlore.dev>
In-Reply-To: <574130@nixpkgs.nixlore.dev>
References: <574130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574130#issuecomment-6180368470
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 574130 --additional-package pleroma.tests --additional-package ejabberd.tests`
Commit: `1011f7447090ffebf7fc68b9ae2f3f4c260b2759`

---
### `x86_64-linux`

  ⏩ 4 packages marked as broken and skipped:

- firezone-server
- firezone-server-api
- firezone-server-domain
- firezone-server-web

  ✅ 2 tests built:

- ejabberd.tests.ejabberd
- pleroma.tests.pleroma

  ✅ 121 packages built:

- akkoma
- elixir_1_17 (beam27Packages.elixir_1_17)
- elixir (beam27Packages.elixir, elixir_1_18)
- beam27Packages.elixir_1_19
- beam27Packages.elixir_1_20
- beam27Packages.elvis-erlang
- erlang_27 (beam27Packages.erlang)
- beam27Packages.erlfmt
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.expert
- beam27Packages.hex
- lfe (beam27Packages.lfe)
- beam27Packages.livebook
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
- beam28Packages.ex_doc
- beam28Packages.expert
- beam28Packages.hex
- beam28Packages.livebook
- beam28Packages.pc
- rebar (beam28Packages.rebar)
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam28Packages.webdriver
- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam29Packages.elixir-ls
- beam29Packages.elixir_1_20
- beam29Packages.elvis-erlang
- beam29Packages.erlang
- beam29Packages.erlfmt
- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.hex
- beam29Packages.livebook
- beam29Packages.pc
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
- beamMinimal27Packages.erlang
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.expert
- beamMinimal27Packages.hex
- beamMinimal27Packages.lfe
- beamMinimal27Packages.livebook
- beamMinimal27Packages.pc
- beamMinimal27Packages.rebar
- beamMinimal27Packages.rebar3
- beamMinimal27Packages.rebar3-nix
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.rebar3-proper
- beamMinimal27Packages.webdriver
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elixir_1_20
- beamMinimal28Packages.erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.hex
- beamMinimal28Packages.expert
- beamMinimal28Packages.pc
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.rebar
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.webdriver
- beamMinimal28Packages.rebar3-proper
- beamMinimal29Packages.elixir-ls
- beamMinimal29Packages.elixir (beamMinimal29Packages.elixir_1_18)
- beamMinimal29Packages.elixir_1_20
- beamMinimal29Packages.erlang
- beamMinimal29Packages.erlfmt
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.hex
- beamMinimal29Packages.expert
- beamMinimal29Packages.livebook
- beamMinimal29Packages.pc
- beamMinimal29Packages.rebar
- beamMinimal29Packages.rebar3
- beamMinimal29Packages.rebar3-proper
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.webdriver
- cl
- couchdb3
- elixir-ls (beam27Packages.elixir-ls)
- ejabberd
- gleam
- mix2nix
- mercury
- notmuch-bower
- mobilizon
- plausible
- pinchflat
- pleroma
- protoc-gen-elixir
- rabbitmq-server
- tsung
- wings
- yaws

---
### `aarch64-linux`

  ⏩ 4 packages marked as broken and skipped:

- firezone-server-api
- firezone-server
- firezone-server-domain
- firezone-server-web

  ✅ 2 tests built:

- ejabberd.tests.ejabberd
- pleroma.tests.pleroma

  ✅ 121 packages built:

- akkoma
- beam27Packages.elixir_1_19
- elixir-ls (beam27Packages.elixir-ls)
- beam27Packages.elixir_1_20
- elixir_1_17 (beam27Packages.elixir_1_17)
- elixir (beam27Packages.elixir, elixir_1_18)
- erlang_27 (beam27Packages.erlang)
- beam27Packages.erlfmt
- beam27Packages.hex
- beam27Packages.elvis-erlang
- lfe (beam27Packages.lfe)
- beam27Packages.livebook
- beam27Packages.pc
- beam27Packages.rebar3
- beam27Packages.rebar
- beam27Packages.rebar3-nix
- beam27Packages.webdriver
- beam27Packages.rebar3-proper
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- elixir_1_19 (beam28Packages.elixir_1_19)
- beam28Packages.elixir_1_20
- beam28Packages.elixir-ls
- erlang (beam28Packages.erlang, erlang_28)
- erlfmt (beam28Packages.erlfmt)
- elvis-erlang (beam28Packages.elvis-erlang)
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.pc
- beam28Packages.livebook
- rebar (beam28Packages.rebar)
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam27Packages.expert
- ex_doc (beam27Packages.ex_doc)
- beam28Packages.webdriver
- beam28Packages.rebar3-proper
- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam29Packages.elixir-ls
- beam29Packages.erlang
- beam29Packages.elixir_1_20
- beam29Packages.erlfmt
- beam29Packages.hex
- beam29Packages.expert
- beam29Packages.pc
- beam29Packages.elvis-erlang
- beam29Packages.rebar3
- beam29Packages.livebook
- beam29Packages.rebar
- beam29Packages.rebar3-nix
- beam29Packages.webdriver
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beam29Packages.rebar3-proper
- beamMinimal27Packages.elixir-ls
- beamMinimal27Packages.elixir_1_17
- beamMinimal27Packages.elixir_1_20
- beamMinimal27Packages.elixir_1_19
- beam28Packages.expert
- beamMinimal27Packages.erlang
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.hex
- beamMinimal27Packages.expert
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.rebar
- beamMinimal27Packages.pc
- beamMinimal27Packages.lfe
- beamMinimal27Packages.rebar3
- beamMinimal27Packages.webdriver
- beamMinimal27Packages.rebar3-proper
- beamMinimal27Packages.livebook
- beamMinimal27Packages.rebar3-nix
- beam29Packages.ex_doc
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.erlang
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_20
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.hex
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.rebar
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.expert
- beamMinimal28Packages.elvis-erlang
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.webdriver
- beamMinimal28Packages.rebar3-nix
- beamMinimal29Packages.elixir (beamMinimal29Packages.elixir_1_18)
- beamMinimal28Packages.rebar3-proper
- beamMinimal29Packages.erlang
- beamMinimal29Packages.elixir_1_20
- beamMinimal29Packages.elixir-ls
- beamMinimal29Packages.hex
- beamMinimal29Packages.erlfmt
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.rebar
- beamMinimal29Packages.rebar3
- beamMinimal29Packages.pc
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.livebook
- beamMinimal29Packages.expert
- beamMinimal29Packages.rebar3-proper
- beamMinimal29Packages.webdriver
- beamMinimal29Packages.rebar3-nix
- cl
- couchdb3
- mix2nix
- mercury
- gleam
- notmuch-bower
- ejabberd
- plausible
- mobilizon
- protoc-gen-elixir
- rabbitmq-server
- tsung
- wings
- pleroma
- yaws
- pinchflat
