From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] erlang: 29.0.4 -> 29.0.5, 28.5.0.4 -> 28.5.0.5, 27.3.4.15 -> 27.3.4.16
Date: Tue, 04 Aug 2026 19:46:57 +0000
Message-ID: <549216.c5183834456@nixpkgs.nixlore.dev>
In-Reply-To: <549216@nixpkgs.nixlore.dev>
References: <549216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549216#issuecomment-5183834456
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 549216 --additional-package pleroma.tests --additional-package ejabberd.tests --skip-package notmuch-bower --skip-package mercury --skip-package mobilizon --skip-package infer --skip-package wings --skip-package pinchflat --skip-package sonic-pi`
Commit: `05a80fdf50554976218d1ae38769c34220e63243`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- firezone-server
- firezone-server-api
- firezone-server-domain
- firezone-server-web

  :white_check_mark: 118 packages built:

- akkoma
- elixir (beam27Packages.elixir, elixir_1_18)
- elixir-ls (beam27Packages.elixir-ls)
- elixir_1_17 (beam27Packages.elixir_1_17)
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
- ejabberd
- ejabberd.tests.ejabberd
- gleam
- mix2nix
- plausible
- pleroma
- pleroma.tests.pleroma
- protoc-gen-elixir
- rabbitmq-server
- tsung
- yaws

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- firezone-server
- firezone-server-api
- firezone-server-domain
- firezone-server-web

  :white_check_mark: 118 packages built:

- akkoma
- elixir (beam27Packages.elixir, elixir_1_18)
- elixir-ls (beam27Packages.elixir-ls)
- elixir_1_17 (beam27Packages.elixir_1_17)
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
- ejabberd
- ejabberd.tests.ejabberd
- gleam
- mix2nix
- plausible
- pleroma
- pleroma.tests.pleroma
- protoc-gen-elixir
- rabbitmq-server
- tsung
- yaws
