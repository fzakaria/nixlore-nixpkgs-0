From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdman: 2024.07.05 -> 2026.11.13
Date: Sat, 14 Nov 2026 23:59:09 +0000
Message-ID: <588166.c6886240244@nixpkgs.nixlore.dev>
In-Reply-To: <588166@nixpkgs.nixlore.dev>
References: <588166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588166#issuecomment-6886240244
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588166`
Commit: [`76cbe9e8e02dfd07b9ed3081c882cdc4cd72e564`](https://github.com/NixOS/nixpkgs/commit/76cbe9e8e02dfd07b9ed3081c882cdc4cd72e564) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76cbe9e8e02dfd07b9ed3081c882cdc4cd72e564..pull/588166/head))
Merge: [`d6a0af0ec6d07f9a9b58c14d3f709d7ab51c325b`](https://github.com/NixOS/nixpkgs/commit/d6a0af0ec6d07f9a9b58c14d3f709d7ab51c325b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43655610036/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4ffkl15sfiwss3qva4cwizkcfcphmilk-stdman-2026.11.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3s8pdqah1sjx0rrnxf3h4d57k3n8mp0l-stdman-2026.11.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l6imlq8yaqjgg3lva5hiqly4kflph3pc-stdman-2026.11.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stdman

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stdman

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stdman
