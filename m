From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] beamPackages: enable __structuredAttrs and strictDeps for builders
Date: Fri, 28 Aug 2026 21:18:47 +0000
Message-ID: <557472.c5457869515@nixpkgs.nixlore.dev>
In-Reply-To: <557472@nixpkgs.nixlore.dev>
References: <557472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557472#issuecomment-5457869515
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557472 --additional-package pleroma.tests --additional-package ejabberd.tests`
Commit: `75d21464320cd0d63e0ee548202f763ef68efec9`

---
### `x86_64-linux`

  :white_check_mark: 68 packages built:

- akkoma
- beam27Packages.beamModuleInstallHook (beam28Packages.beamModuleInstallHook, beam29Packages.beamModuleInstallHook, beamMinimal27Packages.beamModuleInstallHook, beamMinimal28Packages.beamModuleInstallHook, beamMinimal29Packages.beamModuleInstallHook)
- beam27Packages.elvis-erlang
- beam27Packages.erlfmt
- beam27Packages.ex_doc
- beam27Packages.expert
- beam27Packages.lfe
- beam27Packages.livebook
- beam27Packages.mixAppConfigPatchHook (beam28Packages.mixAppConfigPatchHook, beam29Packages.mixAppConfigPatchHook, beamMinimal27Packages.mixAppConfigPatchHook, beamMinimal28Packages.mixAppConfigPatchHook, beamMinimal29Packages.mixAppConfigPatchHook)
- beam27Packages.pc
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- elvis-erlang (beam28Packages.elvis-erlang)
- erlfmt (beam28Packages.erlfmt)
- beam28Packages.ex_doc
- beam28Packages.expert
- beam28Packages.lfe
- beam28Packages.livebook
- beam28Packages.pc
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam29Packages.elvis-erlang
- beam29Packages.erlfmt
- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.lfe
- beam29Packages.livebook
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
- beamMinimal27Packages.rebar3-nix
- beamMinimal27Packages.rebar3-proper
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.expert
- beamMinimal28Packages.lfe
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.erlfmt
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.lfe
- beamMinimal29Packages.livebook
- beamMinimal29Packages.pc
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- ejabberd
- ejabberd.tests.ejabberd
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- mobilizon
- pinchflat
- plausible
- pleroma
- pleroma.tests.pleroma
- protoc-gen-elixir

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ejabberd.tests.ejabberd

  :white_check_mark: 67 packages built:

- akkoma
- beam27Packages.beamModuleInstallHook (beam28Packages.beamModuleInstallHook, beam29Packages.beamModuleInstallHook, beamMinimal27Packages.beamModuleInstallHook, beamMinimal28Packages.beamModuleInstallHook, beamMinimal29Packages.beamModuleInstallHook)
- beam27Packages.elvis-erlang
- beam27Packages.erlfmt
- beam27Packages.ex_doc
- beam27Packages.expert
- beam27Packages.lfe
- beam27Packages.livebook
- beam27Packages.mixAppConfigPatchHook (beam28Packages.mixAppConfigPatchHook, beam29Packages.mixAppConfigPatchHook, beamMinimal27Packages.mixAppConfigPatchHook, beamMinimal28Packages.mixAppConfigPatchHook, beamMinimal29Packages.mixAppConfigPatchHook)
- beam27Packages.pc
- beam27Packages.rebar3-nix
- beam27Packages.rebar3-proper
- elvis-erlang (beam28Packages.elvis-erlang)
- erlfmt (beam28Packages.erlfmt)
- beam28Packages.ex_doc
- beam28Packages.expert
- beam28Packages.lfe
- beam28Packages.livebook
- beam28Packages.pc
- beam28Packages.rebar3-nix
- beam28Packages.rebar3-proper
- beam29Packages.elvis-erlang
- beam29Packages.erlfmt
- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.lfe
- beam29Packages.livebook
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
- beamMinimal27Packages.rebar3-nix
- beamMinimal27Packages.rebar3-proper
- beamMinimal28Packages.elvis-erlang
- beamMinimal28Packages.erlfmt
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.expert
- beamMinimal28Packages.lfe
- livebook (beamMinimal28Packages.livebook)
- beamMinimal28Packages.pc
- beamMinimal28Packages.rebar3-nix
- beamMinimal28Packages.rebar3-proper
- beamMinimal29Packages.elvis-erlang
- beamMinimal29Packages.erlfmt
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.lfe
- beamMinimal29Packages.livebook
- beamMinimal29Packages.pc
- beamMinimal29Packages.rebar3-nix
- beamMinimal29Packages.rebar3-proper
- ejabberd
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- mobilizon
- pinchflat
- plausible
- pleroma
- pleroma.tests.pleroma
- protoc-gen-elixir

---

ejabberd.tests.ejabberd
<pre>    ^
  File &quot;/nix/store/j90z8dcvcjd2i05kicxx9a79lq0iay4y-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 370, in systemctl
    return self.execute(f&quot;systemctl {q}&quot;)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/j90z8dcvcjd2i05kicxx9a79lq0iay4y-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 722, in execute
    return self._execute(
           ~~~~~~~~~~~~~^
        command=command,
        ^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        timeout=as_timedelta(timeout) if timeout is not None else None,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/j90z8dcvcjd2i05kicxx9a79lq0iay4y-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 983, in _execute
    self.connect()
    ~~~~~~~~~~~~^^
  File &quot;/nix/store/j90z8dcvcjd2i05kicxx9a79lq0iay4y-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/machine/__init__.py&quot;, line 1172, in connect
    raise RuntimeError(&quot;Shell did not start in time&quot;)
RuntimeError: Shell did not start in time</pre>
