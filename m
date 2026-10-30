From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beamPackages.elixir: 1.18.5 -> 1.18.6, 1.19.6 -> 1.19.7, 1.20.4 -> 1.20.5
Date: Fri, 30 Oct 2026 19:26:28 +0000
Message-ID: <581078.c6531704198@nixpkgs.nixlore.dev>
In-Reply-To: <581078@nixpkgs.nixlore.dev>
References: <581078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581078#issuecomment-6531704198
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581078`
Commit: `94dc3ec1d7933d6e53ae1bda38630bd053e612d0`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- pinchflat

  ✅ 57 packages built:

- beam27Packages.elixir (beam27Packages.elixir_1_18)
- beam27Packages.elixir-ls
- beam27Packages.elixir_1_20
- beam27Packages.elixir_1_19
- beam27Packages.hex
- beam27Packages.ex_doc
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- elixir-ls (beam28Packages.elixir-ls)
- beam28Packages.elixir_1_19
- beam28Packages.elixir_1_20
- beam28Packages.ex_doc
- beam28Packages.expert
- beam28Packages.hex
- beam27Packages.livebook
- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam29Packages.elixir-ls
- beam29Packages.elixir_1_20
- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.hex
- beam29Packages.livebook
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beamMinimal27Packages.elixir-ls
- beam28Packages.livebook
- beamMinimal27Packages.elixir_1_20
- beamMinimal27Packages.elixir_1_19
- beamMinimal27Packages.expert
- beamMinimal27Packages.hex
- beamMinimal27Packages.livebook
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal28Packages.elixir-ls
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elixir_1_20
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.expert
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.elixir (beamMinimal29Packages.elixir_1_18)
- beamMinimal29Packages.elixir-ls
- beamMinimal29Packages.elixir_1_20
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.hex
- beamMinimal27Packages.ex_doc
- firezone-server (firezone-server-domain)
- beamMinimal29Packages.livebook
- firezone-server-api
- firezone-server-web
- mix2nix
- paseo-relay
- beam27Packages.expert
- protoc-gen-elixir
- rabbitmq-server
- plausible
- pinchflat-ngx
- pleroma
- mobilizon

---
### `aarch64-darwin`

  ⏩ 1 package marked as broken and skipped:

- pinchflat

  ❌ 1 package failed to build:

- beam29Packages.livebook

  ✅ 53 packages built:

- beam27Packages.elixir (beam27Packages.elixir_1_18)
- beam27Packages.elixir_1_19
- beam27Packages.hex
- beam27Packages.ex_doc
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- elixir-ls (beam28Packages.elixir-ls)
- beam28Packages.elixir_1_19
- beam27Packages.elixir-ls
- beam27Packages.elixir_1_20
- beam27Packages.livebook
- beam28Packages.hex
- beam28Packages.livebook
- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam29Packages.elixir-ls
- beam29Packages.elixir_1_20
- beam28Packages.elixir_1_20
- beam28Packages.expert
- beam29Packages.hex
- beam28Packages.ex_doc
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beamMinimal27Packages.elixir-ls
- beamMinimal27Packages.elixir_1_19
- beamMinimal27Packages.elixir_1_20
- beamMinimal27Packages.ex_doc
- beamMinimal27Packages.expert
- beamMinimal27Packages.hex
- beam29Packages.ex_doc
- beam29Packages.expert
- beamMinimal28Packages.elixir (beamMinimal28Packages.elixir_1_18)
- beamMinimal27Packages.livebook
- beamMinimal28Packages.ex_doc
- beamMinimal28Packages.expert
- beamMinimal28Packages.hex
- livebook (beamMinimal28Packages.livebook)
- beamMinimal29Packages.elixir (beamMinimal29Packages.elixir_1_18)
- beamMinimal29Packages.elixir-ls
- beamMinimal29Packages.elixir_1_20
- beamMinimal29Packages.ex_doc
- beamMinimal29Packages.expert
- beamMinimal29Packages.hex
- beamMinimal29Packages.livebook
- mix2nix
- beamMinimal28Packages.elixir_1_19
- beamMinimal28Packages.elixir-ls
- beam27Packages.expert
- beamMinimal28Packages.elixir_1_20
- plausible
- protoc-gen-elixir
- paseo-relay
- rabbitmq-server
- pleroma
- mobilizon
- pinchflat-ngx

---

beam29Packages.livebook
<pre>===&gt; Compiling aws_credentials
===&gt; compile options: {erl_opts, [debug_info,warn_missing_spec_all]}.
===&gt; files to analyze [&quot;/nix/var/nix/builds/nix-33960-935558183/deps/aws_credentials/src/aws_credentials_sup.erl&quot;,
                       &quot;/nix/var/nix/builds/nix-33960-935558183/deps/aws_credentials/src/aws_credentials_app.erl&quot;,
                       &quot;/nix/var/nix/builds/nix-33960-935558183/deps/aws_credentials/src/aws_credentials.erl&quot;,
                       &quot;/nix/var/nix/builds/nix-33960-935558183/deps/aws_credentials/src/aws_credentials_env.erl&quot;,
                       &quot;/nix/var/nix/builds/nix-33960-935558183/deps/aws_credentials/src/aws_credentials_ecs.erl&quot;,
                       &quot;/nix/var/nix/builds/nix-33960-935558183/deps/aws_credentials/src/aws_credentials_ec2.erl&quot;,
                       &quot;/nix/var/nix/builds/nix-33960-935558183/deps/aws_credentials/src/aws_credentials_httpc.erl&quot;,
                       &quot;/nix/var/nix/builds/nix-33960-935558183/deps/aws_credentials/src/aws_credentials_file.erl&quot;,
                       &quot;/nix/var/nix/builds/nix-33960-935558183/deps/aws_credentials/src/aws_credentials_provider.erl&quot;]
===&gt;      Compiled aws_credentials_provider.erl
===&gt;      Compiled aws_credentials_app.erl
===&gt;      Compiled aws_credentials_sup.erl
compile: warnings being treated as errors
aws_credentials.erl:6:2: the callback gen_server:format_status(_,_) is deprecated; use format_status/1 instead
===&gt; Compiling src/aws_credentials.erl failed
aws_credentials.erl:6:2: the callback gen_server:format_status(_,_) is deprecated; use format_status/1 instead

** (Mix) Could not compile dependency :aws_credentials, &quot;/nix/store/q5mgkm2ymk3f36d1475by6w13gk0dqgp-rebar3-3.28.0/bin/rebar3 bare compile --paths /nix/var/nix/builds/nix-33960-935558183/source/_build/prod/lib/*/ebin&quot; command failed. Errors may have been logged above. You can recompile this dependency with &quot;mix deps.compile aws_credentials --force&quot;, update it with &quot;mix deps.update aws_credentials&quot; or clean it with &quot;mix deps.clean aws_credentials&quot;</pre>
