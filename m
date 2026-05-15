From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.hex: 2.4.1 -> 2.4.2
Date: Fri, 15 May 2026 18:28:42 +0000
Message-ID: <520567.c4462275095@nixpkgs.nixlore.dev>
In-Reply-To: <520567@nixpkgs.nixlore.dev>
References: <520567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520567#issuecomment-4462275095
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 520567`
Commit: `61c7cd73fbcdca3c9cf721fc7358a08c8b9370e2`

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.livebook
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.livebook
- mobilizon

  :white_check_mark: 26 packages built:

- akkoma
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.expert
- beam27Packages.hex
- beam27Packages.livebook
- beam28Packages.ex_doc
- beam28Packages.expert
- beam28Packages.hex
- beam28Packages.livebook
- beam29Packages.hex
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.expert
- beamMinimal27Packages.hex
- beamMinimal27Packages.livebook
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.expert
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.hex
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- pinchflat
- plausible
- pleroma
- protoc-gen-elixir

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.livebook
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.livebook

  :white_check_mark: 24 packages built:

- akkoma
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.expert
- beam27Packages.hex
- beam27Packages.livebook
- beam28Packages.ex_doc
- beam28Packages.expert
- beam28Packages.hex
- beam28Packages.livebook
- beam29Packages.hex
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.expert
- beamMinimal27Packages.hex
- beamMinimal27Packages.livebook
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.expert
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.hex
- mobilizon
- pinchflat
- plausible
- pleroma
- protoc-gen-elixir

---

Error logs: `aarch64-linux`

mobilizon
<pre>
    formats: [html: &quot;View&quot;, json: &quot;View&quot;, ...]

Listing all formats your application renders.

warning: the :namespace option given to Mobilizon.Web.ExportController is deprecated.
Set &quot;plug :put_layout, html: Mobilizon.Web.LayoutView&quot; instead

Compiling lib/graphql/schema.ex (it&#x27;s taking more than 10s)

== Compilation error in file lib/web/endpoint.ex ==
** (UndefinedFunctionError) function Replug.init/1 is undefined (module Replug is not available). Make sure the module name is correct and has been specified in full (or that an alias has been defined)
    (replug 0.1.0) Replug.init([plug: {Plug.Parsers, [pass: [&quot;*/*&quot;], json_decoder: Jason]}, opts: {Mobilizon.Web.PlugConfigs, :parsers}])
    (plug 1.19.1) lib/plug/builder.ex:341: Plug.Builder.init_module_plug/4
    (plug 1.19.1) lib/plug/builder.ex:322: anonymous fn/5 in Plug.Builder.compile/3
    (elixir 1.18.4) lib/enum.ex:2546: Enum.&quot;-reduce/3-lists^foldl/2-0-&quot;/3
    (plug 1.19.1) lib/plug/builder.ex:320: Plug.Builder.compile/3
    (plug 1.19.1) expanding macro: Plug.Builder.__before_compile__/1
    lib/web/endpoint.ex:1: Mobilizon.Web.Endpoint (module)</pre>
