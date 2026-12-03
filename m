From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmime3: 3.2.15 -> 3.2.16
Date: Thu, 03 Dec 2026 00:48:42 +0000
Message-ID: <596703.c7363617242@nixpkgs.nixlore.dev>
In-Reply-To: <596703@nixpkgs.nixlore.dev>
References: <596703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596703#issuecomment-7363617242
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 596703`
Commit: [`3d4ad8b62b543f1844da4a6f446512a68fa0b774`](https://github.com/NixOS/nixpkgs/commit/3d4ad8b62b543f1844da4a6f446512a68fa0b774) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d4ad8b62b543f1844da4a6f446512a68fa0b774..pull/596703/head))
Merge: [`6083c3156ed178ae14ef63596a038c94eb274c0b`](https://github.com/NixOS/nixpkgs/commit/6083c3156ed178ae14ef63596a038c94eb274c0b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47002732445/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q3rwkjfxp60c7anydd4mnjxmf0k9zlmx-notmuch-0.40-info \
  /nix/store/nl5hqlrsqqjfqpcjwnp9267brl0sg5fn-notmuch-0.40-bindingconfig \
  /nix/store/hvdbpjx21s30248jyap7vy5acc5r6cib-notmuch-0.40-man \
  /nix/store/pcy59alshajq42r4kdvnw12a0ksnf14z-gmime-3.2.16-dev \
  /nix/store/ajf7dn3w6svz4zksdzxr9v5r8jiw4xr8-notmuch-0.40-vim \
  /nix/store/9wayr9qzkjjslpidifiqsjg1phwwcdhy-gmime-3.2.16 \
  /nix/store/nzpi1slj1x6hjgn4khy082wq0mkpdi5b-notmuch-0.40-emacs \
  /nix/store/5pv47l78jh5n6v7islwnpq08k9m54610-notmuch-0.40
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 18 packages failed to build:

- aerc
- afew
- haskellPackages.notmuch
- lbdb
- lieer
- meli
- mu
- muchsync
- mujmap
- neomutt
- notifymuch
- notmuch-addrlookup
- notmuch-mailmover
- python313Packages.notmuch
- python313Packages.notmuch2
- python314Packages.notmuch
- python314Packages.notmuch2
- vimPlugins.notmuch-vim

  :white_check_mark: 2 packages built:

- gmime3
- notmuch
