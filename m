From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apacheHttpd: 2.4.67 -> 2.4.68
Date: Wed, 10 Jun 2026 05:48:01 +0000
Message-ID: <530173.c4666963790@nixpkgs.nixlore.dev>
In-Reply-To: <530173@nixpkgs.nixlore.dev>
References: <530173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530173#issuecomment-4666963790
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 530173 --package perlPackages.GoferTransporthttp --package perlPackages.mod_perl2`
Commit: [`8bae9e015bc75289968a93d039efd5099a214240`](https://github.com/NixOS/nixpkgs/commit/8bae9e015bc75289968a93d039efd5099a214240) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8bae9e015bc75289968a93d039efd5099a214240..pull/530173/head))
Merge: [`8ca8835ca8a3a864d6298dd2a5530cd671d5e342`](https://github.com/NixOS/nixpkgs/commit/8ca8835ca8a3a864d6298dd2a5530cd671d5e342)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27255044588

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-530173-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/3wlbr8z0gzbwgs59askingfrms52wp4c-perl5.42.0-GoferTransport-http-1.017 \
  /nix/store/lrvsq277h6v665il0fkapa81wi37hyri-perl5.42.0-GoferTransport-http-1.017-devdoc \
  /nix/store/6db8bf4g91gp1gwxspsfsrmp3mfbfi4c-perl5.42.0-mod_perl-2.0.13 \
  /nix/store/zs199rsmbj5p1mlph5d4k0zl66m3nqmn-perl5.42.0-mod_perl-2.0.13-devdoc
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-530173-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/65xvg7ca99q1dni0irbwizbpq5bvjhp4-perl5.42.0-GoferTransport-http-1.017 \
  /nix/store/03gviayid1hp3sd6xjpz5r697sgd9vjz-perl5.42.0-GoferTransport-http-1.017-devdoc \
  /nix/store/wpqizxcy31y9hkc01qkg1az9c700zgzs-perl5.42.0-mod_perl-2.0.13 \
  /nix/store/pgiygvj1s337hjhg07rjzzpcmajpsfbv-perl5.42.0-mod_perl-2.0.13-devdoc
```
---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- perlPackages.GoferTransporthttp
- perlPackages.mod_perl2

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- perlPackages.GoferTransporthttp
- perlPackages.mod_perl2
