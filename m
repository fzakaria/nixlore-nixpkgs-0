From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest-cli: 12.0.11 -> 12.0.12
Date: Fri, 13 Nov 2026 07:34:27 +0000
Message-ID: <587423.c6847033443@nixpkgs.nixlore.dev>
In-Reply-To: <587423@nixpkgs.nixlore.dev>
References: <587423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587423#issuecomment-6847033443
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587423`
Commit: [`86577fb47630aa4c454a08cf35b33498bf9e2bac`](https://github.com/NixOS/nixpkgs/commit/86577fb47630aa4c454a08cf35b33498bf9e2bac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86577fb47630aa4c454a08cf35b33498bf9e2bac..pull/587423/head))
Merge: [`58909a4e636d23f2bb349bd1370700558fe66aea`](https://github.com/NixOS/nixpkgs/commit/58909a4e636d23f2bb349bd1370700558fe66aea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43385648573/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s53sykjx0qg0lpv4f6sv5llmzshvmqiw-nest-cli-12.0.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3cf9h64b76a2cc4180ahgf9px2wchf4l-nest-cli-12.0.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1rmjk1k33mzbgcz1m65ja2v9cvcii7vn-nest-cli-12.0.12
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nest-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nest-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nest-cli
