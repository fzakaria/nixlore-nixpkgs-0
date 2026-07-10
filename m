From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebar3: enable __structuredAttrs + strictDeps, cleanup
Date: Fri, 10 Jul 2026 23:43:45 +0000
Message-ID: <540340.c4940435794@nixpkgs.nixlore.dev>
In-Reply-To: <540340@nixpkgs.nixlore.dev>
References: <540340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540340#issuecomment-4940435794
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540340`
Commit: `b2df76a3ec458c4d4ded15ee9b9b0d7b4b83a9be`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- firezone-server
- firezone-server-api
- firezone-server-domain
- firezone-server-web

  :x: 1 package failed to build:

- sonic-pi

  :white_check_mark: 65 packages built:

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
- beam29Packages.erlfmt
- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.livebook
- beam29Packages.pc
- beam29Packages.rebar3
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
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.livebook
- beamMinimal29Packages.pc
- beamMinimal29Packages.rebar3
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- cl
- ejabberd
- mobilizon
- pinchflat
- plausible
- pleroma
- protoc-gen-elixir
- wings

---

sonic-pi
<pre>self-connect-mode is &quot;Don&#x27;t restrict self connect requests&quot;
Cannot create RT messagebuffer thread: Operation not permitted (1)
Retrying messagebuffer thread without RT scheduling
Cannot create messagebuffer thread: Operation not permitted (1)
Cannot create RT messagebuffer thread: Operation not permitted (1)
Retrying messagebuffer thread without RT scheduling
Cannot create messagebuffer thread: Operation not permitted (1)
Cannot create RT messagebuffer thread: Operation not permitted (1)
Retrying messagebuffer thread without RT scheduling
Cannot create messagebuffer thread: Operation not permitted (1)
Cannot lock down 107341340 byte memory area (Cannot allocate memory)
Cannot create thread res = 1
JackMessageBuffer::Create cannot start thread
Cannot create message buffer
Cannot create thread res = 1
Cannot start thread
JackServer::Start() failed with -1
Failed to start server
parallel: This job finished:
jackd -rd dummy</pre>
