From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] erlang: set latest version to OTP 28
Date: Wed, 08 Oct 2025 18:05:13 +0000
Message-ID: <449917.c3382654877@nixpkgs.nixlore.dev>
In-Reply-To: <449917@nixpkgs.nixlore.dev>
References: <449917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449917#issuecomment-3382654877
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 449917`
Commit: `062dfb837959a5d45a6077f2716e0255ac917a36`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- sonic-pi

  :white_check_mark: 14 packages built:

- cl
- couchdb3
- ejabberd
- erlang-language-platform
- lexical
- mercury
- mix2nix
- next-ls
- notmuch-bower
- pinchflat
- protoc-gen-elixir
- tsung
- wings
- yaws

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- sonic-pi

  :white_check_mark: 14 packages built:

- cl
- couchdb3
- ejabberd
- erlang-language-platform
- lexical
- mercury
- mix2nix
- next-ls
- notmuch-bower
- pinchflat
- protoc-gen-elixir
- tsung
- wings
- yaws

---
### `aarch64-darwin`

  :white_check_mark: 8 packages built:

- erlang-language-platform
- lexical
- mercury
- mix2nix
- next-ls
- pinchflat
- protoc-gen-elixir
- tsung

---

Error logs: `x86_64-linux`

firezone-server
<pre>/build/elixir
Finished pnpmConfigHook
configurePhase completed in 3 minutes 4 seconds
Running phase: buildPhase
==&gt; domain
Compiling 243 files (.ex)
Generating Domain.CLDR for 2 locales named [:en, :und] with a default locale named :en
Generated domain app
==&gt; web
Compiling 130 files (.ex)
Generating Web.CLDR for 2 locales named [:en, :und] with a default locale named :en
Generated web app
==&gt; api
Compiling 65 files (.ex)

== Compilation error in file lib/api/schemas/gateway_schema.ex ==
** (ArgumentError) cannot inject attribute @schema into function/macro because cannot escape #Reference&lt;0.3879155330.1593442310.196386&gt;. The supported values are: lists, tuples, maps, atoms, numbers, bitstrings, PIDs and remote functions in the format &amp;Mod.fun/arity
    (elixir 1.18.4) lib/kernel.ex:3777: Kernel.do_at_escape/2
    (elixir 1.18.4) expanding macro: Kernel.@/1
    lib/api/schemas/gateway_schema.ex:8: API.Schemas.Gateway.Schema.schema/0</pre>

firezone-server-api
<pre>/build/elixir
Finished pnpmConfigHook
configurePhase completed in 2 minutes 47 seconds
Running phase: buildPhase
==&gt; domain
Compiling 243 files (.ex)
Generating Domain.CLDR for 2 locales named [:en, :und] with a default locale named :en
Generated domain app
==&gt; web
Compiling 130 files (.ex)
Generating Web.CLDR for 2 locales named [:en, :und] with a default locale named :en
Generated web app
==&gt; api
Compiling 65 files (.ex)

== Compilation error in file lib/api/schemas/gateway_schema.ex ==
** (ArgumentError) cannot inject attribute @schema into function/macro because cannot escape #Reference&lt;0.1768712844.1593966608.18910&gt;. The supported values are: lists, tuples, maps, atoms, numbers, bitstrings, PIDs and remote functions in the format &amp;Mod.fun/arity
    (elixir 1.18.4) lib/kernel.ex:3777: Kernel.do_at_escape/2
    (elixir 1.18.4) expanding macro: Kernel.@/1
    lib/api/schemas/gateway_schema.ex:8: API.Schemas.Gateway.Schema.schema/0</pre>

firezone-server-web
<pre>/build/elixir
Finished pnpmConfigHook
configurePhase completed in 2 minutes 57 seconds
Running phase: buildPhase
==&gt; domain
Compiling 243 files (.ex)
Generating Domain.CLDR for 2 locales named [:en, :und] with a default locale named :en
Generated domain app
==&gt; web
Compiling 130 files (.ex)
Generating Web.CLDR for 2 locales named [:en, :und] with a default locale named :en
Generated web app
==&gt; api
Compiling 65 files (.ex)

== Compilation error in file lib/api/schemas/gateway_schema.ex ==
** (ArgumentError) cannot inject attribute @schema into function/macro because cannot escape #Reference&lt;0.1222709379.1056571393.1602&gt;. The supported values are: lists, tuples, maps, atoms, numbers, bitstrings, PIDs and remote functions in the format &amp;Mod.fun/arity
    (elixir 1.18.4) lib/kernel.ex:3777: Kernel.do_at_escape/2
    (elixir 1.18.4) expanding macro: Kernel.@/1
    lib/api/schemas/gateway_schema.ex:8: API.Schemas.Gateway.Schema.schema/0</pre>

---

Error logs: `aarch64-linux`

firezone-server
<pre>Finished pnpmConfigHook
configurePhase completed in 2 minutes 8 seconds
Running phase: buildPhase
==&gt; domain
Compiling 243 files (.ex)
Generating Domain.CLDR for 2 locales named [:en, :und] with a default locale named :en
Generated domain app
==&gt; web
Compiling 130 files (.ex)
Generating Web.CLDR for 2 locales named [:en, :und] with a default locale named :en
Compiling lib/web/cldr.ex (it&#x27;s taking more than 10s)
Generated web app
==&gt; api
Compiling 65 files (.ex)

== Compilation error in file lib/api/schemas/actor_schema.ex ==
** (ArgumentError) cannot inject attribute @schema into function/macro because cannot escape #Reference&lt;0.128315749.4009099267.21697&gt;. The supported values are: lists, tuples, maps, atoms, numbers, bitstrings, PIDs and remote functions in the format &amp;Mod.fun/arity
    (elixir 1.18.4) lib/kernel.ex:3777: Kernel.do_at_escape/2
    (elixir 1.18.4) expanding macro: Kernel.@/1
    lib/api/schemas/actor_schema.ex:8: API.Schemas.Actor.Schema.schema/0</pre>

firezone-server-api
<pre>Finished pnpmConfigHook
configurePhase completed in 2 minutes 10 seconds
Running phase: buildPhase
==&gt; domain
Compiling 243 files (.ex)
Generating Domain.CLDR for 2 locales named [:en, :und] with a default locale named :en
Generated domain app
==&gt; web
Compiling 130 files (.ex)
Generating Web.CLDR for 2 locales named [:en, :und] with a default locale named :en
Compiling lib/web/cldr.ex (it&#x27;s taking more than 10s)
Generated web app
==&gt; api
Compiling 65 files (.ex)

== Compilation error in file lib/api/schemas/actor_schema.ex ==
** (ArgumentError) cannot inject attribute @schema into function/macro because cannot escape #Reference&lt;0.1633824328.518389763.204931&gt;. The supported values are: lists, tuples, maps, atoms, numbers, bitstrings, PIDs and remote functions in the format &amp;Mod.fun/arity
    (elixir 1.18.4) lib/kernel.ex:3777: Kernel.do_at_escape/2
    (elixir 1.18.4) expanding macro: Kernel.@/1
    lib/api/schemas/actor_schema.ex:8: API.Schemas.Actor.Schema.schema/0</pre>

firezone-server-web
<pre>Finished pnpmConfigHook
configurePhase completed in 2 minutes 18 seconds
Running phase: buildPhase
==&gt; domain
Compiling 243 files (.ex)
Generating Domain.CLDR for 2 locales named [:en, :und] with a default locale named :en
Compiling lib/domain/cldr.ex (it&#x27;s taking more than 10s)
Generated domain app
==&gt; web
Compiling 130 files (.ex)
Generating Web.CLDR for 2 locales named [:en, :und] with a default locale named :en
Generated web app
==&gt; api
Compiling 65 files (.ex)

== Compilation error in file lib/api/schemas/actor_schema.ex ==
** (ArgumentError) cannot inject attribute @schema into function/macro because cannot escape #Reference&lt;0.2636428931.4008837127.20216&gt;. The supported values are: lists, tuples, maps, atoms, numbers, bitstrings, PIDs and remote functions in the format &amp;Mod.fun/arity
    (elixir 1.18.4) lib/kernel.ex:3777: Kernel.do_at_escape/2
    (elixir 1.18.4) expanding macro: Kernel.@/1
    lib/api/schemas/actor_schema.ex:8: API.Schemas.Actor.Schema.schema/0</pre>
