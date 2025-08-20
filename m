From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] beamPackages.mixRelease: symlink mixFodDeps with MIX_DEPS_PATH
Date: Wed, 20 Aug 2025 18:57:29 +0000
Message-ID: <435322.r3137860857@nixpkgs.nixlore.dev>
In-Reply-To: <435322@nixpkgs.nixlore.dev>
References: <435322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435322#pullrequestreview-3137860857
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm ok with backporting this, but would suggest we wait a week or so to let it hit unstable first.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435322`
Commit: `a9f3c3abbfc9007a4350540a2c613eb3f8dc7c0f`

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- akkoma
- beam26Packages.ex_doc
- ex_doc (beam27Packages.ex_doc)
- beamMinimal26Packages.ex_doc
- beamMinimal27Packages.ex_doc
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- lexical
- livebook
- next-ls
- plausible
- protoc-gen-elixir

---
### `aarch64-darwin`

  :white_check_mark: 10 packages built:

- akkoma
- beam26Packages.ex_doc
- ex_doc (beam27Packages.ex_doc)
- beamMinimal26Packages.ex_doc
- beamMinimal27Packages.ex_doc
- lexical
- livebook
- next-ls
- plausible
- protoc-gen-elixir

Reviewed-by: adamcstephens <adamcstephens@users.noreply.github.com>
