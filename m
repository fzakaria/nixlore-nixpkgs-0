From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ludtwig: 0.14.0 -> 0.15.0
Date: Thu, 12 Nov 2026 14:59:02 +0000
Message-ID: <587212.c6827125378@nixpkgs.nixlore.dev>
In-Reply-To: <587212@nixpkgs.nixlore.dev>
References: <587212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587212#issuecomment-6827125378
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587212`
Commit: [`c4827ea85ffcfd91a23d3f2f7c87720900471b34`](https://github.com/NixOS/nixpkgs/commit/c4827ea85ffcfd91a23d3f2f7c87720900471b34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4827ea85ffcfd91a23d3f2f7c87720900471b34..pull/587212/head))
Merge: [`2f2dc0c1f0d373c8b912820473b3c99764ac7c64`](https://github.com/NixOS/nixpkgs/commit/2f2dc0c1f0d373c8b912820473b3c99764ac7c64)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43241551578/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gw6anpn29qypjgs13izwrd22mw6mais9-ludtwig-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/brh8f5gh9hd29npjf9jmjq8p0zv71zsr-ludtwig-0.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kzybzg2rxvd7mapy352c0s5i9l57kcy0-ludtwig-0.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ludtwig

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ludtwig

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ludtwig
