From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ego: init at 0.2.4
Date: Fri, 16 Oct 2026 07:47:06 +0000
Message-ID: <434623.c6210692935@nixpkgs.nixlore.dev>
In-Reply-To: <434623@nixpkgs.nixlore.dev>
References: <434623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434623#issuecomment-6210692935
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 434623`
Commit: [`e5542e4530fe1d97764126e1f96e2e2ead4595f9`](https://github.com/NixOS/nixpkgs/commit/e5542e4530fe1d97764126e1f96e2e2ead4595f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e5542e4530fe1d97764126e1f96e2e2ead4595f9..pull/434623/head))
Merge: [`fca86adccf83bd1bd81a4bc947cc1a11562ba26c`](https://github.com/NixOS/nixpkgs/commit/fca86adccf83bd1bd81a4bc947cc1a11562ba26c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/38868757069/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/32wa6j238ansyxk7mzvvvm270zfifald-git-ego-0.2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ksxyhxihc58zg1mmh3mkqbfcl3mw6y2i-git-ego-0.2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x90bnd1788301395agnndaidq0m75ywk-git-ego-0.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- git-ego

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- git-ego

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- git-ego
