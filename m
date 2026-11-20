From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiki-go: 1.9.3 -> 1.9.6
Date: Fri, 20 Nov 2026 20:52:45 +0000
Message-ID: <590831.c7050347720@nixpkgs.nixlore.dev>
In-Reply-To: <590831@nixpkgs.nixlore.dev>
References: <590831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590831#issuecomment-7050347720
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590831`
Commit: [`43dc5cb103990227d0c3be05d5eda42970fd931a`](https://github.com/NixOS/nixpkgs/commit/43dc5cb103990227d0c3be05d5eda42970fd931a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/43dc5cb103990227d0c3be05d5eda42970fd931a..pull/590831/head))
Merge: [`d0555491d091aaa179963724f8aada15d13b4f1b`](https://github.com/NixOS/nixpkgs/commit/d0555491d091aaa179963724f8aada15d13b4f1b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44813448826/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jw6wrzq52xmqcsp9zdcdj5hp9004sdi6-wiki-go-1.9.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gfvnqlb2j188mijzssxhf4g06ngnarg0-wiki-go-1.9.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yz0149gfhp62dngiiijymm0p8avpwfll-wiki-go-1.9.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wiki-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wiki-go

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wiki-go
