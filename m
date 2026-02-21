From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] erlang_26: 26.2.5.16 -> 26.2.5.17, erlang_27: 27.3.4.7 -> 27.3.4.8, erlang_28: 28.3.1 -> 28.3.2
Date: Sat, 21 Feb 2026 23:01:35 +0000
Message-ID: <492599.c3939655440@nixpkgs.nixlore.dev>
In-Reply-To: <492599@nixpkgs.nixlore.dev>
References: <492599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492599#issuecomment-3939655440
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492599 --additional-package pleroma.tests --additional-package rabbitmq-server.tests --additional-package mobilizon.tests --additional-package ejabberd.tests --skip-package mercury`
Commit: `70021c958bcaf4bc4f06cb6683e8a541ed4fb0b6`

---
### `x86_64-linux`

  :white_check_mark: 130 packages built:

- akkoma
- beam26Packages.elixir (beam26Packages.elixir_1_18)
- beam26Packages.elixir-ls
- elixir_1_15 (beam26Packages.elixir_1_15)
- elixir_1_16 (beam26Packages.elixir_1_16)
- beam26Packages.elixir_1_17
- beam26Packages.elixir_1_19
- beam26Packages.elvis-erlang
- erlang_26 (beam26Packages.erlang)
- beam26Packages.erlfmt
- beam26Packages.ex_doc
- beam26Packages.hex
- beam26Packages.lfe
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
- beam27Packages.elixir_1_19
- beam27Packages.elvis-erlang
- erlang_27 (beam27Packages.erlang)
- beam27Packages.erlfmt
- ex_doc (beam27Packages.ex_doc)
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
- elvis-erlang (beam28Packages.elvis-erlang)
- erlang (beam28Packages.erlang, erlang_28)
- erlfmt (beam28Packages.erlfmt)
- beam28Packages.ex_doc
- beam28Packages.hex
- beam28Packages.livebook
- beam28Packages.pc
- rebar (beam28Packages.rebar)
- rebar3 (beam28Packages.rebar3)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam28Packages.webdriver
- beamMinimal26Packages.elixir (beamMinimal26Packages.elixir_1_18)
- beamMinimal26Packages.elixir-ls
- beamMinimal26Packages.elixir_1_15
- beamMinimal26Packages.elixir_1_16
- beamMinimal26Packages.elixir_1_17
- beamMinimal26Packages.elixir_1_19
- beamMinimal26Packages.elvis-erlang
- beamMinimal26Packages.erlang
- beamMinimal26Packages.erlfmt
- beamMinimal26Packages.ex_doc
- beamMinimal26Packages.hex
- beamMinimal26Packages.lfe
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
- cl
- couchdb3
- ejabberd
- ejabberd.tests.ejabberd
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- gleam
- lexical
- mix2nix
- mobilizon
- mobilizon.tests.mobilizon
- next-ls
- notmuch-bower
- pinchflat
- plausible
- pleroma
- pleroma.tests.pleroma
- protoc-gen-elixir
- rabbitmq-server
- rabbitmq-server.doc
- rabbitmq-server.man
- rabbitmq-server.tests.vm-test
- sonic-pi
- tsung
- wings
- yaws
