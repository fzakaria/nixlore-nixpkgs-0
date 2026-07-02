From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterleaks: 1.5.0 -> 1.6.1
Date: Thu, 02 Jul 2026 02:19:16 +0000
Message-ID: <537578.r4614022145@nixpkgs.nixlore.dev>
In-Reply-To: <537578@nixpkgs.nixlore.dev>
References: <537578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537578#pullrequestreview-4614022145
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
```console
> tree
.
└── betterleaks-x86_64-linux
    ├── bin
    │   └── betterleaks
    └── share
        ├── bash-completion
        │   └── completions
        │       └── betterleaks.bash
        ├── fish
        │   └── vendor_completions.d
        │       └── betterleaks.fish
        └── zsh
            └── site-functions
                └── _betterleaks

10 directories, 4 files

> betterleaks-x86_64-linux/bin/betterleaks config path
env:BETTERLEAKS_CONFIG:/nix/store/5j4a6i4bdhbc0id1cxxkahs38ldlz755-.betterleaks.toml
```
The new `config sub-command` looks different from https://github.com/NixOS/nixpkgs/pull/500477

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537578`
Commit: `fce514111b1606e510bda6a02561b498dfdb1ffd`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- betterleaks

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- betterleaks

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- betterleaks

Reviewed-by: kachick <kachick@users.noreply.github.com>
