From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] beamPackages.elixir_1_20: 1.20.3 -> 1.20.4, elixir_1_19: 1.19.5 -> 1.19.6, elixir_1_18: 1.18.4 -> 1.18.5
Date: Fri, 28 Aug 2026 20:28:40 +0000
Message-ID: <557452.c5457432215@nixpkgs.nixlore.dev>
In-Reply-To: <557452@nixpkgs.nixlore.dev>
References: <557452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557452#issuecomment-5457432215
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557452 --additional-package pleroma.tests --additional-package ejabberd.tests --skip-package notmuch-bower --skip-package mercury --skip-package mobilizon --skip-package infer --skip-package wings --skip-package pinchflat --skip-package sonic-pi`
Commit: `044f8ed32d3ae84cc0331ebc5b5e778a9f556920`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- firezone-server
- firezone-server-api
- firezone-server-domain
- firezone-server-web

  :white_check_mark: 53 packages built:

- elixir (beam27Packages.elixir, elixir_1_18)
- elixir-ls (beam27Packages.elixir-ls)
- beam27Packages.elixir_1_19
- beam27Packages.elixir_1_20
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.expert
- beam27Packages.hex
- beam27Packages.livebook
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- elixir_1_19 (beam28Packages.elixir_1_19)
- beam28Packages.elixir_1_20
- beam28Packages.ex_doc
- beam28Packages.expert
- beam28Packages.hex
- beam28Packages.livebook
- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam29Packages.elixir-ls
- beam29Packages.elixir_1_20
- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.hex
- beam29Packages.livebook
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beamMinimal27Packages.elixir-ls
- beamMinimal27Packages.elixir_1_19
- beamMinimal27Packages.elixir_1_20
- beamMinimal27Packages.ex_doc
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
- beamMinimal29Packages.livebook
- ejabberd.tests.ejabberd
- mix2nix
- plausible
- pleroma
- pleroma.tests.pleroma
- protoc-gen-elixir
- rabbitmq-server

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- firezone-server
- firezone-server-api
- firezone-server-domain
- firezone-server-web

  :white_check_mark: 53 packages built:

- elixir (beam27Packages.elixir, elixir_1_18)
- elixir-ls (beam27Packages.elixir-ls)
- beam27Packages.elixir_1_19
- beam27Packages.elixir_1_20
- ex_doc (beam27Packages.ex_doc)
- beam27Packages.expert
- beam27Packages.hex
- beam27Packages.livebook
- beam28Packages.elixir (beam28Packages.elixir_1_18)
- beam28Packages.elixir-ls
- elixir_1_19 (beam28Packages.elixir_1_19)
- beam28Packages.elixir_1_20
- beam28Packages.ex_doc
- beam28Packages.expert
- beam28Packages.hex
- beam28Packages.livebook
- beam29Packages.elixir (beam29Packages.elixir_1_18)
- beam29Packages.elixir-ls
- beam29Packages.elixir_1_20
- beam29Packages.ex_doc
- beam29Packages.expert
- beam29Packages.hex
- beam29Packages.livebook
- beamMinimal27Packages.elixir (beamMinimal27Packages.elixir_1_18)
- beamMinimal27Packages.elixir-ls
- beamMinimal27Packages.elixir_1_19
- beamMinimal27Packages.elixir_1_20
- beamMinimal27Packages.ex_doc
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
- beamMinimal29Packages.livebook
- ejabberd.tests.ejabberd
- mix2nix
- plausible
- pleroma
- pleroma.tests.pleroma
- protoc-gen-elixir
- rabbitmq-server
