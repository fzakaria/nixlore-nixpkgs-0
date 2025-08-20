From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.mixRelease: symlink mixFodDeps with MIX_DEPS_PATH
Date: Wed, 20 Aug 2025 13:45:03 +0000
Message-ID: <434632.r3136687747@nixpkgs.nixlore.dev>
In-Reply-To: <434632@nixpkgs.nixlore.dev>
References: <434632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434632#pullrequestreview-3136687747
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not sure the value in running with the MacOS sandbox in that action, since Hydra doesn't use the sandbox either and it has known issues.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434632`
Commit: `25a4bf11b3e8ed458ee7acedb2cd6552d7001229`

---
### `aarch64-darwin`

  :white_check_mark: 12 packages built:

- akkoma
- beam26Packages.ex_doc
- ex_doc (beam27Packages.ex_doc)
- beam28Packages.ex_doc
- beamMinimal26Packages.ex_doc
- beamMinimal27Packages.ex_doc
- beamMinimal28Packages.ex_doc
- lexical
- livebook
- next-ls
- plausible
- protoc-gen-elixir

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
