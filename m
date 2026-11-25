From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] gotenberg: 8.40.0 -> 9.9.2
Date: Wed, 25 Nov 2026 13:20:54 +0000
Message-ID: <593048.c7163645773@nixpkgs.nixlore.dev>
In-Reply-To: <593048@nixpkgs.nixlore.dev>
References: <593048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593048#issuecomment-7163645773
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 593048`
Commit: [`20e48bf866fa6c7f15a669ba44d1b46e8b864c6a`](https://github.com/NixOS/nixpkgs/commit/20e48bf866fa6c7f15a669ba44d1b46e8b864c6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20e48bf866fa6c7f15a669ba44d1b46e8b864c6a..pull/593048/head))
Merge: [`24211594be2ccac390addf8791d86b6e1e7971db`](https://github.com/NixOS/nixpkgs/commit/24211594be2ccac390addf8791d86b6e1e7971db)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45621551833/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/yj3s1zjw2fsr21yk8jck90syxicfk65g-gotenberg-9.9.2 \
  /nix/store/nzfmmj9rqhw486v4bnnp7pbvl243mcbk-gotenberg-9.9.2-hyphen
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- gotenberg
