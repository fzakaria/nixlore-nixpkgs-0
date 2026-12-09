From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.11] erlang: 29.1.3 -> 29.2, 28.5.0.9 -> 28.5.0.10, 27.3.4.20 -> 27.3.4.21
Date: Wed, 09 Dec 2026 23:27:11 +0000
Message-ID: <600039.c7569288666@nixpkgs.nixlore.dev>
In-Reply-To: <600039@nixpkgs.nixlore.dev>
References: <600039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600039#issuecomment-7569288666
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 600039 --additional-package pleroma.tests --additional-package ejabberd.tests`
Commit: `7aa4beee94182b6b8489a034d5a773fcaf8efe40`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- pinchflat

  ✅ 2 tests built:

- ejabberd.tests.ejabberd
- pleroma.tests.pleroma

  ✅ 124 packages built:

- akkoma
- beam27Packages.elixir (beam27Packages.elixir_1_18)
- beam27Packages.elixir_1_17
- beam27Packages.elixir-ls
- beam27Packages.elixir_1_19
- beam27Packages.elixir_1_20
- beam27Packages.erlang
- beam27Packages.erlfmt
- beam27Packages.ex_doc
- beam27Packages.elvis-erlang
- beam27Packages.hex
- beam27Packages.lfe
- beam27Packages.livebook
- beam27Packages.rebar
- beam27Packages.pc
- beam27Packages.rebar3
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- elixir-ls (beam28Packages.elixir-ls)
- beam28Packages.elixir_1_19
- beam28Packages.elixir_1_20
- beam28Packages.erlang
- erlfmt (beam28Packages.erlfmt)
- beam27Packages.expert
- elvis-erlang (beam28Packages.elvis-erlang)
- beam28Packages.hex
- beam28Packages.ex_doc
- beam28Packages.lfe
- beam28Packages.livebook
- rebar (beam28Packages.rebar)
- rebar3 (beam28Packages.rebar3)
- beam28Packages.expert
- beam28Packages.pc
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam29Packages.elixir-ls
- beam29Packages.erlang
- beam29Packages.elixir_1_20
- beam29Packages.erlfmt
- beam29Packages.elvis-erlang
- beam29Packages.expert
- beam29Packages.hex
- beam29Packages.lfe
- beam29Packages.pc
- beam29Packages.livebook
- beam29Packages.rebar
- beam29Packages.rebar3
- beam29Packages.rebar3-nix
- beam29Packages.rebar3-proper
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beamMinimal27Packages.elixir-ls
- beamMinimal27Packages.elixir_1_17
- beamMinimal27Packages.elixir_1_19
- beamMinimal27Packages.elixir_1_20
- beamMinimal27Packages.erlang
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.elvis-erlang
- beam29Packages.ex_doc
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.hex
- beamMinimal27Packages.lfe
- beamMinimal27Packages.expert
- beamMinimal27Packages.rebar
- beamMinimal27Packages.rebar3
- beamMinimal27Packages.pc
- beamMinimal27Packages.livebook
- beamMinimal27Packages.rebar3-proper
- beamMinimal27Packages.rebar3-nix
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_20
- beamMinimal28Packages.erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.hex
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.expert
- beamMinimal28Packages.lfe
- beamMinimal28Packages.rebar
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.rebar3-nix
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.rebar3-proper
- beamMinimal29Packages.elixir-ls
- beamMinimal29Packages.elixir (beamMinimal29Packages.elixir_1_18)
- beamMinimal29Packages.erlang
- beamMinimal29Packages.elixir_1_20
- beamMinimal29Packages.erlfmt
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.hex
- beamMinimal29Packages.expert
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.lfe
- beamMinimal29Packages.rebar
- beamMinimal29Packages.rebar3
- beamMinimal29Packages.livebook
- beamMinimal29Packages.pc
- beamMinimal29Packages.rebar3-nix
- cl
- couchdb3
- beamMinimal29Packages.rebar3-proper
- firezone-server (firezone-server-domain)
- firezone-server-api
- ejabberd
- firezone-server-web
- gleam
- mercury
- mix2nix
- infer
- mobilizon
- paseo-relay
- notmuch-bower
- plausible
- pleroma
- protoc-gen-elixir
- rabbitmq-server
- pinchflat-ngx
- wings
- yaws
- tsung

---
### `aarch64-linux`

  ⏩ 1 package marked as broken and skipped:

- pinchflat

  ❌ 2 packages failed to build:

- ejabberd.tests.ejabberd
- pleroma.tests.pleroma

  ✅ 124 packages built:

- akkoma
- beam27Packages.elixir_1_19
- beam27Packages.elixir_1_17
- beam27Packages.elixir (beam27Packages.elixir_1_18)
- beam27Packages.erlang
- beam27Packages.elixir_1_20
- beam27Packages.erlfmt
- beam27Packages.expert
- beam27Packages.hex
- beam27Packages.elixir-ls
- beam27Packages.lfe
- beam27Packages.rebar
- beam27Packages.elvis-erlang
- beam27Packages.rebar3
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- elixir-ls (beam28Packages.elixir-ls)
- beam28Packages.elixir_1_19
- beam28Packages.elixir_1_20
- beam28Packages.erlang
- beam27Packages.pc
- erlfmt (beam28Packages.erlfmt)
- elvis-erlang (beam28Packages.elvis-erlang)
- beam28Packages.expert
- beam28Packages.lfe
- beam28Packages.hex
- beam27Packages.ex_doc
- beam28Packages.livebook
- beam28Packages.pc
- rebar3 (beam28Packages.rebar3)
- rebar (beam28Packages.rebar)
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam27Packages.livebook
- beam29Packages.elixir_1_20
- beam29Packages.erlang
- beam29Packages.elixir-ls
- beam29Packages.erlfmt
- beam29Packages.hex
- beam29Packages.ex_doc
- beam29Packages.lfe
- beam29Packages.livebook
- beam29Packages.rebar
- beam29Packages.elvis-erlang
- beam29Packages.pc
- beam29Packages.rebar3
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beam29Packages.rebar3-nix
- beam29Packages.rebar3-proper
- beamMinimal27Packages.elixir_1_17
- beamMinimal27Packages.elixir-ls
- beamMinimal27Packages.elixir_1_19
- beamMinimal27Packages.elixir_1_20
- beamMinimal27Packages.erlang
- beam28Packages.ex_doc
- beamMinimal27Packages.erlfmt
- beamMinimal27Packages.hex
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.livebook
- beamMinimal27Packages.expert
- beamMinimal27Packages.rebar
- beamMinimal27Packages.rebar3
- beamMinimal27Packages.elvis-erlang
- beamMinimal27Packages.lfe
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal27Packages.pc
- beamMinimal27Packages.rebar3-proper
- beamMinimal27Packages.rebar3-nix
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.erlang
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elixir_1_20
- beam29Packages.expert
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.hex
- beamMinimal28Packages.lfe
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.expert
- beamMinimal28Packages.rebar
- beamMinimal28Packages.rebar3
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.pc
- beamMinimal29Packages.elixir (beamMinimal29Packages.elixir_1_18)
- beamMinimal28Packages.rebar3-nix
- beamMinimal29Packages.elixir_1_20
- beamMinimal28Packages.rebar3-proper
- beamMinimal29Packages.elixir-ls
- beamMinimal29Packages.erlang
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.erlfmt
- beamMinimal29Packages.hex
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.rebar
- beamMinimal29Packages.rebar3
- beamMinimal29Packages.lfe
- beamMinimal29Packages.livebook
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.pc
- cl
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- couchdb3
- firezone-server-api
- firezone-server (firezone-server-domain)
- firezone-server-web
- ejabberd
- mercury
- mix2nix
- notmuch-bower
- gleam
- paseo-relay
- plausible
- mobilizon
- infer
- protoc-gen-elixir
- rabbitmq-server
- pleroma
- wings
- yaws
- tsung
- pinchflat-ngx

---

ejabberd.tests.ejabberd
<pre>    ^
  File &quot;/nix/store/93pjxffx41k1i5bpkgvnacbq0gvmzxyv-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 495, in systemctl
    return self.execute(self._systemctl_command(q, user))
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/93pjxffx41k1i5bpkgvnacbq0gvmzxyv-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 994, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/93pjxffx41k1i5bpkgvnacbq0gvmzxyv-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1283, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/93pjxffx41k1i5bpkgvnacbq0gvmzxyv-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1444, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>
