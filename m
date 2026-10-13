From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maubot: build frontend from source
Date: Tue, 13 Oct 2026 18:44:58 +0000
Message-ID: <568061.c6152680446@nixpkgs.nixlore.dev>
In-Reply-To: <568061@nixpkgs.nixlore.dev>
References: <568061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568061#issuecomment-6152680446
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 568061 --tests`
Commit: [`934849ba4ae2d872ae6a20eca41e6b7b930cb7c2`](https://github.com/NixOS/nixpkgs/commit/934849ba4ae2d872ae6a20eca41e6b7b930cb7c2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/934849ba4ae2d872ae6a20eca41e6b7b930cb7c2..pull/568061/head))
Merge: [`0c256c05102c1841aac473095f2daa2872a933d2`](https://github.com/NixOS/nixpkgs/commit/0c256c05102c1841aac473095f2daa2872a933d2)

Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/38448137685/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/pkvrx9bpr7y3sr0b1zfzgmzvv319fcbk-maubot-tests \
  /nix/store/48rvaq56y743sa60f0r56yvnfp3gcs0a-maubot-0.6.0 \
  /nix/store/6msy99x2yvgqsdj0p24y0492vd3fnj08-maubot-0.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/3m5nw8z8nbz5v2mgqarypij8x2rci0n2-maubot-0.6.0-dist \
  /nix/store/kn8fc57izdyh3i2gxiqci4azb9qq5vl8-maubot-0.6.0 \
  /nix/store/i9xr21spz6djvv6vc7zrvq9zw3b3nqw8-maubot-tests
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/2mbh39ai6gm16w9ka96ms33nsz8xlmaa-maubot-0.6.0-dist \
  /nix/store/4g55pfx33m7rh9pcvz4p0arwwv1q0g26-maubot-tests \
  /nix/store/gkhmv8gdmk5yj5bdnr1m9b9h9k5ivkiv-maubot-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- maubot.tests.simple

  :white_check_mark: 1 package built:

- maubot

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- maubot.tests.simple

  :white_check_mark: 1 package built:

- maubot

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 test built:

- maubot.tests.simple

  :white_check_mark: 1 package built:

- maubot
